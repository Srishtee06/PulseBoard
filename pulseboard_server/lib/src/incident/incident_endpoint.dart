import 'dart:math';

import 'package:serverpod/serverpod.dart' hide Responder;

import '../generated/protocol.dart';

/// Endpoint powering PulseBoard real-time incident war-rooms.
///
/// Uses PostgreSQL for durable state + append-only audit logging, atomic
/// conditional SQL UPDATEs for task mutex locking / handoffs / stale-lock
/// recovery, and typed Serverpod Streams over per-room channels
/// (`room:<INC-XXXX>`).
class IncidentEndpoint extends Endpoint {
  static final Random _random = Random.secure();

  /// Threshold after which a responder without a heartbeat or action is
  /// considered disconnected and their held locks become reclaimable.
  static const Duration _staleLockThreshold = Duration(seconds: 15);

  static const Map<PlaybookTemplate, List<String>> _playbookTasks =
      <PlaybookTemplate, List<String>>{
        PlaybookTemplate.databaseOutage: <String>[
          'Check PostgreSQL connection pool',
          'Inspect slow queries and active locks',
          'Verify read replica replication lag',
          'Prepare failover target and comms',
        ],
        PlaybookTemplate.badDeployRollback: <String>[
          'Inspect canary metrics and error spikes',
          'Rollback deployment to last good tag',
          'Verify service health checks',
          'Run post-rollback smoke tests',
        ],
        PlaybookTemplate.eventOpsAvFailure: <String>[
          'Verify backup mic and audio routing',
          'Check projector and HDMI signal feed',
          'Switch presenter to local slide deck',
          'Notify stage lead and run-of-show',
        ],
      };

  static const List<String> _avatarPalette = <String>[
    '#2563EB', // Cobalt
    '#7C3AED', // Violet
    '#0D9488', // Teal
    '#D97706', // Amber
    '#DB2777', // Rose
    '#4F46E5', // Indigo
    '#059669', // Emerald
    '#EA580C', // Orange
  ];

  static const Map<SeverityLevel, int> _severityRank = <SeverityLevel, int>{
    SeverityLevel.sev3: 1,
    SeverityLevel.sev2: 2,
    SeverityLevel.sev1: 3,
  };

  /// Creates a new war-room with a unique 4-digit `INC-XXXX` code and seeds
  /// 4 tasks from the selected [playbook] template.
  Future<RoomSnapshot> createRoom(
    Session session,
    String displayName, {
    String? title,
    PlaybookTemplate? playbook,
  }) async {
    final cleanName = _requireDisplayName(displayName);
    final selectedPlaybook = playbook ?? PlaybookTemplate.databaseOutage;
    final rawTitle = title?.trim() ?? '';
    final cleanTitle = rawTitle.isEmpty
        ? _formatPlaybookTitle(selectedPlaybook)
        : _limit(rawTitle, 100);
    final now = DateTime.now().toUtc();
    final roomCode = await _generateUniqueRoomCode(session);
    final starterTasks =
        _playbookTasks[selectedPlaybook] ??
        _playbookTasks[PlaybookTemplate.databaseOutage]!;

    final snapshot = await session.db.transaction((tx) async {
      final room = await IncidentRoom.db.insertRow(
        session,
        IncidentRoom(
          code: roomCode,
          title: cleanTitle,
          severity: SeverityLevel.sev3,
          peakSeverity: SeverityLevel.sev3,
          status: RoomStatus.active,
          createdAt: now,
          createdByName: cleanName,
        ),
        transaction: tx,
      );

      final responder = await Responder.db.insertRow(
        session,
        Responder(
          roomId: room.id!,
          displayName: cleanName,
          presence: PresenceStatus.investigating,
          avatarColorHex: _pickAvatarColor(cleanName),
          joinedAt: now,
          lastSeenAt: now,
        ),
        transaction: tx,
      );

      final tasks = <ActionTask>[];
      for (var i = 0; i < starterTasks.length; i++) {
        final task = await ActionTask.db.insertRow(
          session,
          ActionTask(
            roomId: room.id!,
            title: starterTasks[i],
            status: TaskStatus.open,
            backupRequested: false,
            createdAt: now.add(Duration(milliseconds: i)),
          ),
          transaction: tx,
        );
        tasks.add(task);
      }

      final createdEvent = await TimelineEvent.db.insertRow(
        session,
        TimelineEvent(
          roomId: room.id!,
          eventType: TimelineEventType.roomCreated,
          actorName: cleanName,
          summary:
              '$cleanName opened war-room $roomCode (${_formatPlaybookLabel(selectedPlaybook)} · ${_formatSeverity(SeverityLevel.sev3)})',
          newValue: _formatSeverity(SeverityLevel.sev3),
          createdAt: now,
        ),
        transaction: tx,
      );

      final joinedEvent = await TimelineEvent.db.insertRow(
        session,
        TimelineEvent(
          roomId: room.id!,
          eventType: TimelineEventType.responderJoined,
          actorName: cleanName,
          summary: '$cleanName joined as Investigating',
          newValue: _formatPresence(PresenceStatus.investigating),
          createdAt: now.add(const Duration(milliseconds: 1)),
        ),
        transaction: tx,
      );

      return RoomSnapshot(
        room: room,
        currentResponder: responder,
        responders: <Responder>[responder],
        tasks: tasks,
        timeline: <TimelineEvent>[joinedEvent, createdEvent],
      );
    });

    return snapshot;
  }

  /// Joins an existing war-room using either `4021` or `INC-4021`.
  /// Reuses the existing responder record when rejoining with the same name.
  Future<RoomSnapshot> joinRoom(
    Session session,
    String roomCode,
    String displayName,
  ) async {
    final normalizedCode = _normalizeRoomCode(roomCode);
    final cleanName = _requireDisplayName(displayName);
    final now = DateTime.now().toUtc();

    final room = await _requireRoomByCode(session, normalizedCode);

    Responder? createdOrUpdated;
    TimelineEvent? joinEvent;
    var isNewResponder = false;

    final snapshot = await session.db.transaction((tx) async {
      final existing = await Responder.db.findFirstRow(
        session,
        where: (t) =>
            t.roomId.equals(room.id!) & t.displayName.equals(cleanName),
        transaction: tx,
      );

      if (existing != null) {
        createdOrUpdated = await Responder.db.updateRow(
          session,
          existing.copyWith(lastSeenAt: now),
          transaction: tx,
        );
      } else {
        isNewResponder = true;
        createdOrUpdated = await Responder.db.insertRow(
          session,
          Responder(
            roomId: room.id!,
            displayName: cleanName,
            presence: PresenceStatus.investigating,
            avatarColorHex: _pickAvatarColor(cleanName),
            joinedAt: now,
            lastSeenAt: now,
          ),
          transaction: tx,
        );

        joinEvent = await TimelineEvent.db.insertRow(
          session,
          TimelineEvent(
            roomId: room.id!,
            eventType: TimelineEventType.responderJoined,
            actorName: cleanName,
            summary: '$cleanName joined the war-room',
            newValue: _formatPresence(PresenceStatus.investigating),
            createdAt: now,
          ),
          transaction: tx,
        );
      }

      return _loadSnapshot(session, room, createdOrUpdated!, transaction: tx);
    });

    final channel = _channelFor(normalizedCode);
    if (createdOrUpdated != null) {
      await _broadcast(
        session,
        channel,
        RoomEvent(
          type: RoomEventType.responderUpdated,
          responder: createdOrUpdated,
          emittedAt: now,
        ),
      );
    }
    if (isNewResponder && joinEvent != null) {
      await _broadcast(
        session,
        channel,
        RoomEvent(
          type: RoomEventType.timelineAppended,
          timelineEvent: joinEvent,
          emittedAt: now,
        ),
      );
    }

    return snapshot;
  }

  /// Fetches the authoritative full room snapshot (useful after stream reconnects).
  Future<RoomSnapshot> getRoomSnapshot(
    Session session,
    String roomCode,
    int responderId,
  ) async {
    final normalizedCode = _normalizeRoomCode(roomCode);
    final room = await _requireRoomByCode(session, normalizedCode);
    final responder = await _requireResponderInRoom(
      session,
      room.id!,
      responderId,
    );
    return _loadSnapshot(session, room, responder);
  }

  /// Lightweight heartbeat called periodically by active war-room clients to
  /// keep `lastSeenAt` fresh and prevent stale-lock recovery.
  Future<Responder> heartbeat(
    Session session,
    String roomCode,
    int responderId,
  ) async {
    final normalizedCode = _normalizeRoomCode(roomCode);
    final now = DateTime.now().toUtc();

    final room = await _requireRoomByCode(session, normalizedCode);
    final responder = await _requireResponderInRoom(
      session,
      room.id!,
      responderId,
    );
    final updated = await _touchLastSeen(session, responder, now);

    await _broadcast(
      session,
      _channelFor(normalizedCode),
      RoomEvent(
        type: RoomEventType.responderUpdated,
        responder: updated,
        emittedAt: now,
      ),
    );
    return updated;
  }

  /// Live typed Serverpod Stream for all real-time updates in a room.
  Stream<RoomEvent> watchRoom(
    Session session,
    String roomCode,
  ) async* {
    final normalizedCode = _normalizeRoomCode(roomCode);
    final room = await _requireRoomByCode(session, normalizedCode);
    final channel = _channelFor(normalizedCode);

    final stream = session.messages.createStream<RoomEvent>(channel);

    PostMortemSummary? postMortem;
    if (room.status == RoomStatus.resolved) {
      postMortem = await _buildPostMortem(session, room);
    }
    yield RoomEvent(
      type: RoomEventType.snapshotSync,
      room: room,
      postMortem: postMortem,
      emittedAt: DateTime.now().toUtc(),
    );

    await for (final event in stream) {
      yield event;
    }
  }

  /// Updates the room severity (SEV-3 to SEV-1) and appends an immutable audit event.
  Future<IncidentRoom> updateSeverity(
    Session session,
    String roomCode,
    int responderId,
    SeverityLevel newSeverity,
  ) async {
    final normalizedCode = _normalizeRoomCode(roomCode);
    final now = DateTime.now().toUtc();

    final result = await session.db.transaction((tx) async {
      final room = await _requireRoomByCode(
        session,
        normalizedCode,
        transaction: tx,
      );
      _ensureRoomActive(room);
      final responder = await _touchLastSeen(
        session,
        await _requireResponderInRoom(
          session,
          room.id!,
          responderId,
          transaction: tx,
        ),
        now,
        transaction: tx,
      );

      if (room.severity == newSeverity) {
        return (
          room: room,
          event: null as TimelineEvent?,
          responder: responder,
        );
      }

      final previous = room.severity;
      final isEscalation =
          (_severityRank[newSeverity] ?? 0) > (_severityRank[previous] ?? 0);
      final nextPeak =
          (_severityRank[newSeverity] ?? 0) >
              (_severityRank[room.peakSeverity] ?? 0)
          ? newSeverity
          : room.peakSeverity;

      final updatedRoom = await IncidentRoom.db.updateRow(
        session,
        room.copyWith(severity: newSeverity, peakSeverity: nextPeak),
        transaction: tx,
      );

      final verb = isEscalation ? 'escalated' : 'de-escalated';
      final timelineEvent = await TimelineEvent.db.insertRow(
        session,
        TimelineEvent(
          roomId: room.id!,
          eventType: TimelineEventType.severityChanged,
          actorName: responder.displayName,
          summary:
              '${responder.displayName} $verb severity from ${_formatSeverity(previous)} to ${_formatSeverity(newSeverity)}',
          previousValue: _formatSeverity(previous),
          newValue: _formatSeverity(newSeverity),
          createdAt: now,
        ),
        transaction: tx,
      );

      return (room: updatedRoom, event: timelineEvent, responder: responder);
    });

    final channel = _channelFor(normalizedCode);
    await _broadcast(
      session,
      channel,
      RoomEvent(
        type: RoomEventType.responderUpdated,
        responder: result.responder,
        emittedAt: now,
      ),
    );
    if (result.event != null) {
      await _broadcast(
        session,
        channel,
        RoomEvent(
          type: RoomEventType.severityUpdated,
          room: result.room,
          emittedAt: now,
        ),
      );
      await _broadcast(
        session,
        channel,
        RoomEvent(
          type: RoomEventType.timelineAppended,
          timelineEvent: result.event,
          emittedAt: now,
        ),
      );
    }

    return result.room;
  }

  /// Adds a new open action task to the room queue.
  Future<ActionTask> addTask(
    Session session,
    String roomCode,
    int responderId,
    String title,
  ) async {
    final normalizedCode = _normalizeRoomCode(roomCode);
    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty) {
      throw IncidentException(
        message: 'Please enter a task description.',
        code: 'invalid_input',
      );
    }
    final limitedTitle = _limit(cleanTitle, 140);
    final now = DateTime.now().toUtc();

    final result = await session.db.transaction((tx) async {
      final room = await _requireRoomByCode(
        session,
        normalizedCode,
        transaction: tx,
      );
      _ensureRoomActive(room);
      final responder = await _touchLastSeen(
        session,
        await _requireResponderInRoom(
          session,
          room.id!,
          responderId,
          transaction: tx,
        ),
        now,
        transaction: tx,
      );

      final task = await ActionTask.db.insertRow(
        session,
        ActionTask(
          roomId: room.id!,
          title: limitedTitle,
          status: TaskStatus.open,
          backupRequested: false,
          createdAt: now,
        ),
        transaction: tx,
      );

      final event = await TimelineEvent.db.insertRow(
        session,
        TimelineEvent(
          roomId: room.id!,
          eventType: TimelineEventType.taskCreated,
          actorName: responder.displayName,
          summary: '${responder.displayName} added task "$limitedTitle"',
          newValue: 'Open',
          createdAt: now,
        ),
        transaction: tx,
      );

      return (task: task, event: event, responder: responder);
    });

    final channel = _channelFor(normalizedCode);
    await _broadcast(
      session,
      channel,
      RoomEvent(
        type: RoomEventType.responderUpdated,
        responder: result.responder,
        emittedAt: now,
      ),
    );
    await _broadcast(
      session,
      channel,
      RoomEvent(
        type: RoomEventType.taskUpdated,
        task: result.task,
        emittedAt: now,
      ),
    );
    await _broadcast(
      session,
      channel,
      RoomEvent(
        type: RoomEventType.timelineAppended,
        timelineEvent: result.event,
        emittedAt: now,
      ),
    );

    return result.task;
  }

  /// Atomically claims an open task using a conditional PostgreSQL UPDATE mutex.
  Future<ClaimTaskResult> claimTask(
    Session session,
    String roomCode,
    int responderId,
    int taskId,
  ) async {
    final normalizedCode = _normalizeRoomCode(roomCode);
    final now = DateTime.now().toUtc();

    final txOutcome = await session.db.transaction((tx) async {
      final room = await _requireRoomByCode(
        session,
        normalizedCode,
        transaction: tx,
      );
      _ensureRoomActive(room);
      final responder = await _touchLastSeen(
        session,
        await _requireResponderInRoom(
          session,
          room.id!,
          responderId,
          transaction: tx,
        ),
        now,
        transaction: tx,
      );

      final rows = await session.db.unsafeQuery(
        '''
        UPDATE "action_task"
        SET
          "status" = @claimedStatus,
          "claimedById" = @responderId,
          "claimedByName" = @responderName,
          "claimedAt" = @now,
          "backupRequested" = false,
          "backupRequestedAt" = NULL
        WHERE
          "id" = @taskId
          AND "roomId" = @roomId
          AND "status" = @openStatus
          AND "claimedById" IS NULL
        RETURNING "id"
        ''',
        parameters: QueryParameters.named({
          'claimedStatus': TaskStatus.claimed.name,
          'openStatus': TaskStatus.open.name,
          'responderId': responder.id!,
          'responderName': responder.displayName,
          'now': now,
          'taskId': taskId,
          'roomId': room.id!,
        }),
        transaction: tx,
      );

      if (rows.isNotEmpty) {
        final updatedTask = await ActionTask.db.findById(
          session,
          taskId,
          transaction: tx,
        );
        final event = await TimelineEvent.db.insertRow(
          session,
          TimelineEvent(
            roomId: room.id!,
            eventType: TimelineEventType.taskClaimed,
            actorName: responder.displayName,
            summary: '${responder.displayName} claimed "${updatedTask!.title}"',
            previousValue: 'Open',
            newValue: 'Claimed by ${responder.displayName}',
            createdAt: now,
          ),
          transaction: tx,
        );

        return (
          result: ClaimTaskResult(acquired: true, task: updatedTask),
          event: event,
          responder: responder,
        );
      }

      final current = await ActionTask.db.findFirstRow(
        session,
        where: (t) => t.id.equals(taskId) & t.roomId.equals(room.id!),
        transaction: tx,
      );
      if (current == null) {
        throw IncidentException(
          message: 'Action item was not found in this room.',
          code: 'task_not_found',
        );
      }

      final conflictMessage = current.status == TaskStatus.completed
          ? 'Already completed'
          : 'Already claimed by ${current.claimedByName ?? 'another responder'}';

      return (
        result: ClaimTaskResult(
          acquired: false,
          task: current,
          conflictMessage: conflictMessage,
        ),
        event: null as TimelineEvent?,
        responder: responder,
      );
    });

    final channel = _channelFor(normalizedCode);
    await _broadcast(
      session,
      channel,
      RoomEvent(
        type: RoomEventType.responderUpdated,
        responder: txOutcome.responder,
        emittedAt: now,
      ),
    );
    if (txOutcome.result.acquired && txOutcome.event != null) {
      await _broadcast(
        session,
        channel,
        RoomEvent(
          type: RoomEventType.taskUpdated,
          task: txOutcome.result.task,
          emittedAt: now,
        ),
      );
      await _broadcast(
        session,
        channel,
        RoomEvent(
          type: RoomEventType.timelineAppended,
          timelineEvent: txOutcome.event,
          emittedAt: now,
        ),
      );
    }

    return txOutcome.result;
  }

  /// Releases a task lock back to open. Only the current holder can release it.
  Future<ActionTask> releaseTask(
    Session session,
    String roomCode,
    int responderId,
    int taskId,
  ) async {
    final normalizedCode = _normalizeRoomCode(roomCode);
    final now = DateTime.now().toUtc();

    final outcome = await session.db.transaction((tx) async {
      final room = await _requireRoomByCode(
        session,
        normalizedCode,
        transaction: tx,
      );
      _ensureRoomActive(room);
      final responder = await _touchLastSeen(
        session,
        await _requireResponderInRoom(
          session,
          room.id!,
          responderId,
          transaction: tx,
        ),
        now,
        transaction: tx,
      );

      final rows = await session.db.unsafeQuery(
        '''
        UPDATE "action_task"
        SET
          "status" = @openStatus,
          "claimedById" = NULL,
          "claimedByName" = NULL,
          "claimedAt" = NULL,
          "backupRequested" = false,
          "backupRequestedAt" = NULL
        WHERE
          "id" = @taskId
          AND "roomId" = @roomId
          AND "status" = @claimedStatus
          AND "claimedById" = @responderId
        RETURNING "id"
        ''',
        parameters: QueryParameters.named({
          'openStatus': TaskStatus.open.name,
          'claimedStatus': TaskStatus.claimed.name,
          'taskId': taskId,
          'roomId': room.id!,
          'responderId': responder.id!,
        }),
        transaction: tx,
      );

      if (rows.isEmpty) {
        final existing = await ActionTask.db.findFirstRow(
          session,
          where: (t) => t.id.equals(taskId) & t.roomId.equals(room.id!),
          transaction: tx,
        );
        if (existing == null) {
          throw IncidentException(
            message: 'Action item was not found in this room.',
            code: 'task_not_found',
          );
        }
        throw IncidentException(
          message: 'Only the responder holding this task can release it.',
          code: 'not_task_owner',
        );
      }

      final updatedTask = await ActionTask.db.findById(
        session,
        taskId,
        transaction: tx,
      );
      final event = await TimelineEvent.db.insertRow(
        session,
        TimelineEvent(
          roomId: room.id!,
          eventType: TimelineEventType.taskReleased,
          actorName: responder.displayName,
          summary: '${responder.displayName} released "${updatedTask!.title}"',
          previousValue: 'Claimed by ${responder.displayName}',
          newValue: 'Open',
          createdAt: now,
        ),
        transaction: tx,
      );

      return (task: updatedTask, event: event, responder: responder);
    });

    final channel = _channelFor(normalizedCode);
    await _broadcast(
      session,
      channel,
      RoomEvent(
        type: RoomEventType.responderUpdated,
        responder: outcome.responder,
        emittedAt: now,
      ),
    );
    await _broadcast(
      session,
      channel,
      RoomEvent(
        type: RoomEventType.taskUpdated,
        task: outcome.task,
        emittedAt: now,
      ),
    );
    await _broadcast(
      session,
      channel,
      RoomEvent(
        type: RoomEventType.timelineAppended,
        timelineEvent: outcome.event,
        emittedAt: now,
      ),
    );

    return outcome.task;
  }

  /// Marks a claimed task completed. Only the current holder can complete it.
  Future<ActionTask> completeTask(
    Session session,
    String roomCode,
    int responderId,
    int taskId,
  ) async {
    final normalizedCode = _normalizeRoomCode(roomCode);
    final now = DateTime.now().toUtc();

    final outcome = await session.db.transaction((tx) async {
      final room = await _requireRoomByCode(
        session,
        normalizedCode,
        transaction: tx,
      );
      _ensureRoomActive(room);
      final responder = await _touchLastSeen(
        session,
        await _requireResponderInRoom(
          session,
          room.id!,
          responderId,
          transaction: tx,
        ),
        now,
        transaction: tx,
      );

      final rows = await session.db.unsafeQuery(
        '''
        UPDATE "action_task"
        SET
          "status" = @completedStatus,
          "completedAt" = @now,
          "backupRequested" = false,
          "backupRequestedAt" = NULL
        WHERE
          "id" = @taskId
          AND "roomId" = @roomId
          AND "status" = @claimedStatus
          AND "claimedById" = @responderId
        RETURNING "id"
        ''',
        parameters: QueryParameters.named({
          'completedStatus': TaskStatus.completed.name,
          'claimedStatus': TaskStatus.claimed.name,
          'now': now,
          'taskId': taskId,
          'roomId': room.id!,
          'responderId': responder.id!,
        }),
        transaction: tx,
      );

      if (rows.isEmpty) {
        final existing = await ActionTask.db.findFirstRow(
          session,
          where: (t) => t.id.equals(taskId) & t.roomId.equals(room.id!),
          transaction: tx,
        );
        if (existing == null) {
          throw IncidentException(
            message: 'Action item was not found in this room.',
            code: 'task_not_found',
          );
        }
        throw IncidentException(
          message: 'Claim this task before marking it done.',
          code: 'not_task_owner',
        );
      }

      final updatedTask = await ActionTask.db.findById(
        session,
        taskId,
        transaction: tx,
      );
      final event = await TimelineEvent.db.insertRow(
        session,
        TimelineEvent(
          roomId: room.id!,
          eventType: TimelineEventType.taskCompleted,
          actorName: responder.displayName,
          summary: '${responder.displayName} completed "${updatedTask!.title}"',
          previousValue: 'Claimed by ${responder.displayName}',
          newValue: 'Completed',
          createdAt: now,
        ),
        transaction: tx,
      );

      return (task: updatedTask, event: event, responder: responder);
    });

    final channel = _channelFor(normalizedCode);
    await _broadcast(
      session,
      channel,
      RoomEvent(
        type: RoomEventType.responderUpdated,
        responder: outcome.responder,
        emittedAt: now,
      ),
    );
    await _broadcast(
      session,
      channel,
      RoomEvent(
        type: RoomEventType.taskUpdated,
        task: outcome.task,
        emittedAt: now,
      ),
    );
    await _broadcast(
      session,
      channel,
      RoomEvent(
        type: RoomEventType.timelineAppended,
        timelineEvent: outcome.event,
        emittedAt: now,
      ),
    );

    return outcome.task;
  }

  /// Flags a claimed task so teammates see a pulsing backup alert and can take over.
  Future<ActionTask> requestBackup(
    Session session,
    String roomCode,
    int responderId,
    int taskId,
  ) async {
    final normalizedCode = _normalizeRoomCode(roomCode);
    final now = DateTime.now().toUtc();

    final outcome = await session.db.transaction((tx) async {
      final room = await _requireRoomByCode(
        session,
        normalizedCode,
        transaction: tx,
      );
      _ensureRoomActive(room);
      final responder = await _touchLastSeen(
        session,
        await _requireResponderInRoom(
          session,
          room.id!,
          responderId,
          transaction: tx,
        ),
        now,
        transaction: tx,
      );

      final rows = await session.db.unsafeQuery(
        '''
        UPDATE "action_task"
        SET
          "backupRequested" = true,
          "backupRequestedAt" = @now
        WHERE
          "id" = @taskId
          AND "roomId" = @roomId
          AND "status" = @claimedStatus
          AND "claimedById" = @responderId
        RETURNING "id"
        ''',
        parameters: QueryParameters.named({
          'claimedStatus': TaskStatus.claimed.name,
          'now': now,
          'taskId': taskId,
          'roomId': room.id!,
          'responderId': responder.id!,
        }),
        transaction: tx,
      );

      if (rows.isEmpty) {
        final existing = await ActionTask.db.findFirstRow(
          session,
          where: (t) => t.id.equals(taskId) & t.roomId.equals(room.id!),
          transaction: tx,
        );
        if (existing == null) {
          throw IncidentException(
            message: 'Action item was not found in this room.',
            code: 'task_not_found',
          );
        }
        throw IncidentException(
          message: 'Only the responder holding this task can request backup.',
          code: 'not_task_owner',
        );
      }

      final updatedTask = (await ActionTask.db.findById(
        session,
        taskId,
        transaction: tx,
      ))!;

      final event = await TimelineEvent.db.insertRow(
        session,
        TimelineEvent(
          roomId: room.id!,
          eventType: TimelineEventType.backupRequested,
          actorName: responder.displayName,
          summary:
              '${responder.displayName} requested backup on "${updatedTask.title}"',
          previousValue: 'Claimed by ${responder.displayName}',
          newValue: 'Backup Requested',
          createdAt: now,
        ),
        transaction: tx,
      );

      return (task: updatedTask, event: event, responder: responder);
    });

    final channel = _channelFor(normalizedCode);
    await _broadcast(
      session,
      channel,
      RoomEvent(
        type: RoomEventType.responderUpdated,
        responder: outcome.responder,
        emittedAt: now,
      ),
    );
    await _broadcast(
      session,
      channel,
      RoomEvent(
        type: RoomEventType.backupRequested,
        task: outcome.task,
        emittedAt: now,
      ),
    );
    await _broadcast(
      session,
      channel,
      RoomEvent(
        type: RoomEventType.timelineAppended,
        timelineEvent: outcome.event,
        emittedAt: now,
      ),
    );

    return outcome.task;
  }

  /// Atomically transfers ownership of a task whose holder requested backup.
  Future<ActionTask> takeOverTask(
    Session session,
    String roomCode,
    int responderId,
    int taskId,
  ) async {
    final normalizedCode = _normalizeRoomCode(roomCode);
    final now = DateTime.now().toUtc();

    final outcome = await session.db.transaction((tx) async {
      final room = await _requireRoomByCode(
        session,
        normalizedCode,
        transaction: tx,
      );
      _ensureRoomActive(room);
      final responder = await _touchLastSeen(
        session,
        await _requireResponderInRoom(
          session,
          room.id!,
          responderId,
          transaction: tx,
        ),
        now,
        transaction: tx,
      );

      final existing = await ActionTask.db.findFirstRow(
        session,
        where: (t) => t.id.equals(taskId) & t.roomId.equals(room.id!),
        transaction: tx,
      );
      if (existing == null) {
        throw IncidentException(
          message: 'Action item was not found in this room.',
          code: 'task_not_found',
        );
      }

      final previousHolderName = existing.claimedByName ?? 'previous owner';

      final rows = await session.db.unsafeQuery(
        '''
        UPDATE "action_task"
        SET
          "claimedById" = @responderId,
          "claimedByName" = @responderName,
          "claimedAt" = @now,
          "backupRequested" = false,
          "backupRequestedAt" = NULL
        WHERE
          "id" = @taskId
          AND "roomId" = @roomId
          AND "status" = @claimedStatus
          AND "backupRequested" = true
          AND "claimedById" <> @responderId
        RETURNING "id"
        ''',
        parameters: QueryParameters.named({
          'responderId': responder.id!,
          'responderName': responder.displayName,
          'now': now,
          'taskId': taskId,
          'roomId': room.id!,
          'claimedStatus': TaskStatus.claimed.name,
        }),
        transaction: tx,
      );

      if (rows.isEmpty) {
        throw IncidentException(
          message: 'Another responder already took over this task.',
          code: 'takeover_conflict',
        );
      }

      final updatedTask = (await ActionTask.db.findById(
        session,
        taskId,
        transaction: tx,
      ))!;

      final event = await TimelineEvent.db.insertRow(
        session,
        TimelineEvent(
          roomId: room.id!,
          eventType: TimelineEventType.taskTransferred,
          actorName: responder.displayName,
          summary:
              '${responder.displayName} took over "${updatedTask.title}" from $previousHolderName',
          previousValue: 'Claimed by $previousHolderName',
          newValue: 'Claimed by ${responder.displayName}',
          createdAt: now,
        ),
        transaction: tx,
      );

      return (task: updatedTask, event: event, responder: responder);
    });

    final channel = _channelFor(normalizedCode);
    await _broadcast(
      session,
      channel,
      RoomEvent(
        type: RoomEventType.responderUpdated,
        responder: outcome.responder,
        emittedAt: now,
      ),
    );
    await _broadcast(
      session,
      channel,
      RoomEvent(
        type: RoomEventType.taskTransferred,
        task: outcome.task,
        emittedAt: now,
      ),
    );
    await _broadcast(
      session,
      channel,
      RoomEvent(
        type: RoomEventType.timelineAppended,
        timelineEvent: outcome.event,
        emittedAt: now,
      ),
    );

    return outcome.task;
  }

  /// Atomically reclaims a task held by a responder whose `lastSeenAt` is older
  /// than 15 seconds (disconnected).
  Future<ActionTask> reclaimStaleTask(
    Session session,
    String roomCode,
    int responderId,
    int taskId,
  ) async {
    final normalizedCode = _normalizeRoomCode(roomCode);
    final now = DateTime.now().toUtc();

    final outcome = await session.db.transaction((tx) async {
      final room = await _requireRoomByCode(
        session,
        normalizedCode,
        transaction: tx,
      );
      _ensureRoomActive(room);
      final responder = await _touchLastSeen(
        session,
        await _requireResponderInRoom(
          session,
          room.id!,
          responderId,
          transaction: tx,
        ),
        now,
        transaction: tx,
      );

      final existing = await ActionTask.db.findFirstRow(
        session,
        where: (t) => t.id.equals(taskId) & t.roomId.equals(room.id!),
        transaction: tx,
      );
      if (existing == null) {
        throw IncidentException(
          message: 'Action item was not found in this room.',
          code: 'task_not_found',
        );
      }
      if (existing.status != TaskStatus.claimed ||
          existing.claimedById == null) {
        throw IncidentException(
          message: 'This task is no longer locked by another responder.',
          code: 'task_not_claimed',
        );
      }
      if (existing.claimedById == responder.id) {
        throw IncidentException(
          message: 'You already hold the lock on this task.',
          code: 'already_owner',
        );
      }

      final previousHolder = await Responder.db.findById(
        session,
        existing.claimedById!,
        transaction: tx,
      );
      final previousHolderName =
          previousHolder?.displayName ?? existing.claimedByName ?? 'responder';
      if (previousHolder != null &&
          now.difference(previousHolder.lastSeenAt) <= _staleLockThreshold) {
        throw IncidentException(
          message:
              '$previousHolderName is still active — ask them to release or request backup.',
          code: 'lock_not_stale',
        );
      }

      final rows = await session.db.unsafeQuery(
        '''
        UPDATE "action_task"
        SET
          "claimedById" = @responderId,
          "claimedByName" = @responderName,
          "claimedAt" = @now,
          "backupRequested" = false,
          "backupRequestedAt" = NULL
        WHERE
          "id" = @taskId
          AND "roomId" = @roomId
          AND "status" = @claimedStatus
          AND "claimedById" = @previousHolderId
        RETURNING "id"
        ''',
        parameters: QueryParameters.named({
          'responderId': responder.id!,
          'responderName': responder.displayName,
          'now': now,
          'taskId': taskId,
          'roomId': room.id!,
          'claimedStatus': TaskStatus.claimed.name,
          'previousHolderId': existing.claimedById!,
        }),
        transaction: tx,
      );

      if (rows.isEmpty) {
        throw IncidentException(
          message: 'Another responder already reclaimed this stale lock.',
          code: 'reclaim_conflict',
        );
      }

      final updatedTask = (await ActionTask.db.findById(
        session,
        taskId,
        transaction: tx,
      ))!;

      final event = await TimelineEvent.db.insertRow(
        session,
        TimelineEvent(
          roomId: room.id!,
          eventType: TimelineEventType.staleLockReclaimed,
          actorName: responder.displayName,
          summary:
              '${responder.displayName} reclaimed stale lock on "${updatedTask.title}" from $previousHolderName',
          previousValue: 'Claimed by $previousHolderName (stale)',
          newValue: 'Claimed by ${responder.displayName}',
          createdAt: now,
        ),
        transaction: tx,
      );

      return (task: updatedTask, event: event, responder: responder);
    });

    final channel = _channelFor(normalizedCode);
    await _broadcast(
      session,
      channel,
      RoomEvent(
        type: RoomEventType.responderUpdated,
        responder: outcome.responder,
        emittedAt: now,
      ),
    );
    await _broadcast(
      session,
      channel,
      RoomEvent(
        type: RoomEventType.taskTransferred,
        task: outcome.task,
        emittedAt: now,
      ),
    );
    await _broadcast(
      session,
      channel,
      RoomEvent(
        type: RoomEventType.timelineAppended,
        timelineEvent: outcome.event,
        emittedAt: now,
      ),
    );

    return outcome.task;
  }

  /// Updates a responder's live presence status and broadcasts it to the room.
  Future<Responder> updatePresence(
    Session session,
    String roomCode,
    int responderId,
    PresenceStatus presence,
  ) async {
    final normalizedCode = _normalizeRoomCode(roomCode);
    final now = DateTime.now().toUtc();

    final outcome = await session.db.transaction((tx) async {
      final room = await _requireRoomByCode(
        session,
        normalizedCode,
        transaction: tx,
      );
      _ensureRoomActive(room);
      final responder = await _requireResponderInRoom(
        session,
        room.id!,
        responderId,
        transaction: tx,
      );

      if (responder.presence == presence) {
        final refreshed = await _touchLastSeen(
          session,
          responder,
          now,
          transaction: tx,
        );
        return (responder: refreshed, event: null as TimelineEvent?);
      }

      final previous = responder.presence;
      final updatedResponder = await Responder.db.updateRow(
        session,
        responder.copyWith(presence: presence, lastSeenAt: now),
        transaction: tx,
      );

      final event = await TimelineEvent.db.insertRow(
        session,
        TimelineEvent(
          roomId: room.id!,
          eventType: TimelineEventType.presenceChanged,
          actorName: responder.displayName,
          summary:
              '${responder.displayName} is now ${_formatPresence(presence)}',
          previousValue: _formatPresence(previous),
          newValue: _formatPresence(presence),
          createdAt: now,
        ),
        transaction: tx,
      );

      return (responder: updatedResponder, event: event);
    });

    final channel = _channelFor(normalizedCode);
    await _broadcast(
      session,
      channel,
      RoomEvent(
        type: RoomEventType.responderUpdated,
        responder: outcome.responder,
        emittedAt: now,
      ),
    );
    if (outcome.event != null) {
      await _broadcast(
        session,
        channel,
        RoomEvent(
          type: RoomEventType.timelineAppended,
          timelineEvent: outcome.event,
          emittedAt: now,
        ),
      );
    }

    return outcome.responder;
  }

  /// Marks the incident All Clear atomically (idempotent), appends the final
  /// immutable audit event, generates the post-mortem summary, and broadcasts
  /// `incidentResolved` so all connected devices transition together.
  Future<PostMortemSummary> triggerAllClear(
    Session session,
    String roomCode,
    int responderId,
  ) async {
    final normalizedCode = _normalizeRoomCode(roomCode);
    final now = DateTime.now().toUtc();

    final outcome = await session.db.transaction((tx) async {
      final room = await _requireRoomByCode(
        session,
        normalizedCode,
        transaction: tx,
      );
      final responder = await _requireResponderInRoom(
        session,
        room.id!,
        responderId,
        transaction: tx,
      );

      final rows = await session.db.unsafeQuery(
        '''
        UPDATE "incident_room"
        SET
          "status" = @resolvedStatus,
          "resolvedAt" = @now,
          "resolvedByName" = @actorName
        WHERE
          "id" = @roomId
          AND "status" = @activeStatus
        RETURNING "id"
        ''',
        parameters: QueryParameters.named({
          'resolvedStatus': RoomStatus.resolved.name,
          'activeStatus': RoomStatus.active.name,
          'now': now,
          'actorName': responder.displayName,
          'roomId': room.id!,
        }),
        transaction: tx,
      );

      if (rows.isEmpty) {
        final refreshed = (await IncidentRoom.db.findById(
          session,
          room.id!,
          transaction: tx,
        ))!;
        final summary = await _buildPostMortem(
          session,
          refreshed,
          transaction: tx,
        );
        return (
          summary: summary,
          didResolve: false,
          event: null as TimelineEvent?,
          responder: responder,
        );
      }

      final updatedResponder = await Responder.db.updateRow(
        session,
        responder.copyWith(presence: PresenceStatus.allClear, lastSeenAt: now),
        transaction: tx,
      );

      final event = await TimelineEvent.db.insertRow(
        session,
        TimelineEvent(
          roomId: room.id!,
          eventType: TimelineEventType.allClear,
          actorName: responder.displayName,
          summary:
              '${responder.displayName} declared All Clear — incident resolved',
          previousValue: _formatSeverity(room.severity),
          newValue: 'All Clear',
          createdAt: now,
        ),
        transaction: tx,
      );

      final refreshedRoom = (await IncidentRoom.db.findById(
        session,
        room.id!,
        transaction: tx,
      ))!;

      final summary = await _buildPostMortem(
        session,
        refreshedRoom,
        transaction: tx,
      );

      return (
        summary: summary,
        didResolve: true,
        event: event,
        responder: updatedResponder,
      );
    });

    if (outcome.didResolve) {
      final channel = _channelFor(normalizedCode);
      await _broadcast(
        session,
        channel,
        RoomEvent(
          type: RoomEventType.responderUpdated,
          responder: outcome.responder,
          emittedAt: now,
        ),
      );
      if (outcome.event != null) {
        await _broadcast(
          session,
          channel,
          RoomEvent(
            type: RoomEventType.timelineAppended,
            timelineEvent: outcome.event,
            emittedAt: now,
          ),
        );
      }
      await _broadcast(
        session,
        channel,
        RoomEvent(
          type: RoomEventType.incidentResolved,
          room: outcome.summary.room,
          postMortem: outcome.summary,
          emittedAt: now,
        ),
      );
    }

    return outcome.summary;
  }

  /// Returns the post-mortem summary for a room (typically once resolved).
  Future<PostMortemSummary> getPostMortem(
    Session session,
    String roomCode,
  ) async {
    final normalizedCode = _normalizeRoomCode(roomCode);
    final room = await _requireRoomByCode(session, normalizedCode);
    return _buildPostMortem(session, room);
  }

  // ---------------------------------------------------------------------------
  // Internal helpers
  // ---------------------------------------------------------------------------

  Future<Responder> _touchLastSeen(
    Session session,
    Responder responder,
    DateTime now, {
    Transaction? transaction,
  }) {
    return Responder.db.updateRow(
      session,
      responder.copyWith(lastSeenAt: now),
      transaction: transaction,
    );
  }

  Future<RoomSnapshot> _loadSnapshot(
    Session session,
    IncidentRoom room,
    Responder currentResponder, {
    Transaction? transaction,
  }) async {
    final responders = await Responder.db.find(
      session,
      where: (t) => t.roomId.equals(room.id!),
      orderBy: (t) => t.joinedAt,
      transaction: transaction,
    );
    final tasks = await ActionTask.db.find(
      session,
      where: (t) => t.roomId.equals(room.id!),
      orderBy: (t) => t.createdAt,
      transaction: transaction,
    );
    final timeline = await TimelineEvent.db.find(
      session,
      where: (t) => t.roomId.equals(room.id!),
      orderBy: (t) => t.createdAt.desc(),
      transaction: transaction,
    );

    return RoomSnapshot(
      room: room,
      currentResponder: currentResponder,
      responders: responders,
      tasks: tasks,
      timeline: timeline,
    );
  }

  Future<PostMortemSummary> _buildPostMortem(
    Session session,
    IncidentRoom room, {
    Transaction? transaction,
  }) async {
    final responders = await Responder.db.find(
      session,
      where: (t) => t.roomId.equals(room.id!),
      orderBy: (t) => t.joinedAt,
      transaction: transaction,
    );
    final tasks = await ActionTask.db.find(
      session,
      where: (t) => t.roomId.equals(room.id!),
      orderBy: (t) => t.createdAt,
      transaction: transaction,
    );
    final timeline = await TimelineEvent.db.find(
      session,
      where: (t) => t.roomId.equals(room.id!),
      orderBy: (t) => t.createdAt,
      transaction: transaction,
    );

    final endTime = room.resolvedAt ?? DateTime.now().toUtc();
    final durationSeconds = max(
      0,
      endTime.difference(room.createdAt).inSeconds,
    );
    final severityChangesCount = timeline
        .where((e) => e.eventType == TimelineEventType.severityChanged)
        .length;
    final completedTasks = tasks
        .where((t) => t.status == TaskStatus.completed)
        .length;

    return PostMortemSummary(
      room: room,
      durationSeconds: durationSeconds,
      peakSeverity: room.peakSeverity,
      severityChangesCount: severityChangesCount,
      totalTasks: tasks.length,
      completedTasks: completedTasks,
      responders: responders,
      timeline: timeline,
    );
  }

  Future<IncidentRoom> _requireRoomByCode(
    Session session,
    String normalizedCode, {
    Transaction? transaction,
  }) async {
    final room = await IncidentRoom.db.findFirstRow(
      session,
      where: (t) => t.code.equals(normalizedCode),
      transaction: transaction,
    );
    if (room == null) {
      throw IncidentException(
        message:
            'War-room $normalizedCode was not found. Double-check the 4-digit code.',
        code: 'room_not_found',
      );
    }
    return room;
  }

  Future<Responder> _requireResponderInRoom(
    Session session,
    int roomId,
    int responderId, {
    Transaction? transaction,
  }) async {
    final responder = await Responder.db.findFirstRow(
      session,
      where: (t) => t.id.equals(responderId) & t.roomId.equals(roomId),
      transaction: transaction,
    );
    if (responder == null) {
      throw IncidentException(
        message:
            'Your responder session is not registered in this room. Please rejoin.',
        code: 'responder_not_found',
      );
    }
    return responder;
  }

  void _ensureRoomActive(IncidentRoom room) {
    if (room.status == RoomStatus.resolved) {
      throw IncidentException(
        message: 'This incident is already resolved and locked.',
        code: 'room_resolved',
      );
    }
  }

  Future<String> _generateUniqueRoomCode(Session session) async {
    for (var attempt = 0; attempt < 25; attempt++) {
      final digits = 1000 + _random.nextInt(9000);
      final candidate = 'INC-$digits';
      final existing = await IncidentRoom.db.findFirstRow(
        session,
        where: (t) => t.code.equals(candidate),
      );
      if (existing == null) return candidate;
    }
    throw IncidentException(
      message: 'Could not allocate a unique room code. Please retry.',
      code: 'code_generation_failed',
    );
  }

  String _normalizeRoomCode(String raw) {
    final cleaned = raw.trim().toUpperCase().replaceAll(RegExp(r'\s+'), '');
    final digitsMatch = RegExp(r'^(?:INC-)?(\d{4})$').firstMatch(cleaned);
    if (digitsMatch == null) {
      throw IncidentException(
        message: 'Enter a valid 4-digit room code (e.g., 4021 or INC-4021).',
        code: 'invalid_room_code',
      );
    }
    return 'INC-${digitsMatch.group(1)!}';
  }

  String _requireDisplayName(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      throw IncidentException(
        message: 'Please enter your responder display name.',
        code: 'invalid_input',
      );
    }
    return _limit(trimmed, 32);
  }

  String _limit(String value, int maxLength) =>
      value.length <= maxLength ? value : value.substring(0, maxLength);

  String _pickAvatarColor(String name) {
    final sum = name.codeUnits.fold<int>(0, (acc, unit) => acc + unit);
    return _avatarPalette[sum % _avatarPalette.length];
  }

  String _channelFor(String normalizedCode) => 'room:$normalizedCode';

  Future<void> _broadcast(
    Session session,
    String channel,
    RoomEvent event,
  ) async {
    await session.messages.postMessage(channel, event);
  }

  String _formatSeverity(SeverityLevel level) => switch (level) {
    SeverityLevel.sev3 => 'SEV-3',
    SeverityLevel.sev2 => 'SEV-2',
    SeverityLevel.sev1 => 'SEV-1',
  };

  String _formatPresence(PresenceStatus status) => switch (status) {
    PresenceStatus.investigating => 'Investigating',
    PresenceStatus.deployingFix => 'Deploying Fix',
    PresenceStatus.allClear => 'All Clear',
  };

  String _formatPlaybookLabel(PlaybookTemplate playbook) => switch (playbook) {
    PlaybookTemplate.databaseOutage => 'Database Outage',
    PlaybookTemplate.badDeployRollback => 'Bad Deploy / Rollback',
    PlaybookTemplate.eventOpsAvFailure => 'Event Ops / AV Failure',
  };

  String _formatPlaybookTitle(PlaybookTemplate playbook) => switch (playbook) {
    PlaybookTemplate.databaseOutage => 'Database Outage Response',
    PlaybookTemplate.badDeployRollback => 'Bad Deploy Rollback',
    PlaybookTemplate.eventOpsAvFailure => 'Event Ops AV Recovery',
  };
}
