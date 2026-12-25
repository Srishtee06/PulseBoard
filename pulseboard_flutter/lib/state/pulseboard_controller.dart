import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:pulseboard_client/pulseboard_client.dart';

import '../theme/pulseboard_theme.dart';

enum StreamConnectionState { disconnected, connecting, live, reconnecting }

/// Coordinates room creation/join, Serverpod Stream real-time sync, heartbeat
/// liveness tracking, backup handoffs, stale-lock recovery, and post-mortem
/// state for PulseBoard.
class PulseBoardController extends ChangeNotifier {
  PulseBoardController({required this.client});

  final Client client;

  static const Duration heartbeatInterval = Duration(seconds: 8);
  static const Duration staleThreshold = Duration(seconds: 15);

  IncidentRoom? room;
  Responder? currentResponder;
  List<Responder> responders = <Responder>[];
  List<ActionTask> tasks = <ActionTask>[];
  List<TimelineEvent> timeline = <TimelineEvent>[]; // newest first
  PostMortemSummary? postMortem;

  bool isSubmittingEntry = false;
  bool isUpdatingSeverity = false;
  bool isUpdatingPresence = false;
  bool isAddingTask = false;
  bool isResolving = false;
  final Set<int> pendingTaskIds = <int>{};

  String? entryError;
  StreamConnectionState connectionState = StreamConnectionState.disconnected;

  StreamSubscription<RoomEvent>? _streamSub;
  Timer? _reconnectTimer;
  Timer? _heartbeatTimer;
  Timer? _stalenessTicker;
  int _reconnectAttempt = 0;
  bool _disposed = false;
  int _sessionGeneration = 0;

  bool get isInRoom => room != null && currentResponder != null;
  bool get isResolved =>
      room?.status == RoomStatus.resolved || postMortem != null;

  int get completedTaskCount =>
      tasks.where((t) => t.status == TaskStatus.completed).length;

  int get openTaskCount =>
      tasks.where((t) => t.status == TaskStatus.open).length;

  /// Tasks claimed by someone else that have requested backup/handoff.
  List<ActionTask> get backupAlertsForOthers {
    final myId = currentResponder?.id;
    return tasks
        .where(
          (t) =>
              t.status == TaskStatus.claimed &&
              t.backupRequested &&
              t.claimedById != myId,
        )
        .toList();
  }

  /// Looks up a responder in the room by id.
  Responder? responderById(int? id) {
    if (id == null) return null;
    for (final r in responders) {
      if (r.id == id) return r;
    }
    return null;
  }

  /// Returns true when another responder has not sent a heartbeat or action
  /// in more than 15 seconds.
  bool isResponderStale(Responder responder) {
    if (responder.id != null && responder.id == currentResponder?.id) {
      return false;
    }
    final age = DateTime.now().toUtc().difference(responder.lastSeenAt.toUtc());
    return age > staleThreshold;
  }

  /// Returns true when a task is claimed by another responder who is stale.
  bool isTaskLockStale(ActionTask task) {
    if (task.status != TaskStatus.claimed) return false;
    if (task.claimedById == currentResponder?.id) return false;
    final holder = responderById(task.claimedById);
    if (holder == null) return false;
    return isResponderStale(holder);
  }

  /// Creates a new incident room with the selected playbook template.
  Future<bool> createRoom({
    required String displayName,
    String? title,
    PlaybookTemplate playbook = PlaybookTemplate.databaseOutage,
  }) async {
    final trimmedName = displayName.trim();
    if (trimmedName.isEmpty) {
      entryError = 'Please enter your display name.';
      notifyListeners();
      return false;
    }

    isSubmittingEntry = true;
    entryError = null;
    notifyListeners();

    try {
      final snapshot = await client.incident.createRoom(
        trimmedName,
        title: title?.trim().isEmpty == true ? null : title?.trim(),
        playbook: playbook,
      );
      _applySnapshot(snapshot);
      _startStream(snapshot.room.code);
      _startHeartbeat();
      return true;
    } on IncidentException catch (e) {
      entryError = e.message;
      return false;
    } catch (_) {
      entryError =
          'Could not reach the PulseBoard server. Check that it is running.';
      return false;
    } finally {
      isSubmittingEntry = false;
      _safeNotify();
    }
  }

  /// Joins an existing incident room using a 4-digit code (`4021` or `INC-4021`).
  Future<bool> joinRoom({
    required String roomCode,
    required String displayName,
  }) async {
    final trimmedName = displayName.trim();
    if (trimmedName.isEmpty) {
      entryError = 'Please enter your display name.';
      notifyListeners();
      return false;
    }

    final digits = roomCode.trim().toUpperCase().replaceAll(RegExp(r'\s+'), '');
    if (!RegExp(r'^(?:INC-)?\d{4}$').hasMatch(digits)) {
      entryError = 'Enter a valid 4-digit room code (e.g., 4021 or INC-4021).';
      notifyListeners();
      return false;
    }

    isSubmittingEntry = true;
    entryError = null;
    notifyListeners();

    try {
      final snapshot = await client.incident.joinRoom(digits, trimmedName);
      _applySnapshot(snapshot);
      if (snapshot.room.status == RoomStatus.resolved) {
        postMortem = await client.incident.getPostMortem(snapshot.room.code);
      } else {
        _startStream(snapshot.room.code);
        _startHeartbeat();
      }
      return true;
    } on IncidentException catch (e) {
      entryError = e.message;
      return false;
    } catch (_) {
      entryError =
          'Unable to join room. Verify the server connection and try again.';
      return false;
    } finally {
      isSubmittingEntry = false;
      _safeNotify();
    }
  }

  /// Leaves the current room, cancels timers/streams, and returns to the lobby.
  Future<void> leaveRoom() async {
    _sessionGeneration++;
    _stopTimers();
    _reconnectAttempt = 0;
    await _streamSub?.cancel();
    _streamSub = null;

    room = null;
    currentResponder = null;
    responders = <Responder>[];
    tasks = <ActionTask>[];
    timeline = <TimelineEvent>[];
    postMortem = null;
    pendingTaskIds.clear();
    entryError = null;
    isUpdatingSeverity = false;
    isUpdatingPresence = false;
    isAddingTask = false;
    isResolving = false;
    connectionState = StreamConnectionState.disconnected;
    _safeNotify();
  }

  void clearEntryError() {
    if (entryError != null) {
      entryError = null;
      _safeNotify();
    }
  }

  Future<String?> updateSeverity(SeverityLevel level) async {
    final activeRoom = room;
    final me = currentResponder;
    if (activeRoom == null || me == null || me.id == null) return null;
    if (activeRoom.severity == level || isUpdatingSeverity) return null;

    isUpdatingSeverity = true;
    _safeNotify();
    try {
      final updated = await client.incident.updateSeverity(
        activeRoom.code,
        me.id!,
        level,
      );
      room = updated;
      return null;
    } on IncidentException catch (e) {
      return e.message;
    } catch (_) {
      return 'Failed to update severity. Please try again.';
    } finally {
      isUpdatingSeverity = false;
      _safeNotify();
    }
  }

  Future<String?> updatePresence(PresenceStatus status) async {
    final activeRoom = room;
    final me = currentResponder;
    if (activeRoom == null || me == null || me.id == null) return null;
    if (me.presence == status || isUpdatingPresence) return null;

    isUpdatingPresence = true;
    _safeNotify();
    try {
      final updated = await client.incident.updatePresence(
        activeRoom.code,
        me.id!,
        status,
      );
      _upsertResponder(updated);
      return null;
    } on IncidentException catch (e) {
      return e.message;
    } catch (_) {
      return 'Could not update your presence status.';
    } finally {
      isUpdatingPresence = false;
      _safeNotify();
    }
  }

  Future<String?> addTask(String rawTitle) async {
    final activeRoom = room;
    final me = currentResponder;
    if (activeRoom == null || me == null || me.id == null) return null;
    final title = rawTitle.trim();
    if (title.isEmpty) return 'Enter a short action description.';

    isAddingTask = true;
    _safeNotify();
    try {
      final created = await client.incident.addTask(
        activeRoom.code,
        me.id!,
        title,
      );
      _upsertTask(created);
      return null;
    } on IncidentException catch (e) {
      return e.message;
    } catch (_) {
      return 'Could not add action item.';
    } finally {
      isAddingTask = false;
      _safeNotify();
    }
  }

  Future<ClaimTaskResult?> claimTask(int taskId) async {
    final activeRoom = room;
    final me = currentResponder;
    if (activeRoom == null || me == null || me.id == null) return null;
    if (pendingTaskIds.contains(taskId)) return null;

    pendingTaskIds.add(taskId);
    _safeNotify();
    try {
      final result = await client.incident.claimTask(
        activeRoom.code,
        me.id!,
        taskId,
      );
      _upsertTask(result.task);
      return result;
    } finally {
      pendingTaskIds.remove(taskId);
      _safeNotify();
    }
  }

  Future<String?> releaseTask(int taskId) async {
    final activeRoom = room;
    final me = currentResponder;
    if (activeRoom == null || me == null || me.id == null) return null;
    if (pendingTaskIds.contains(taskId)) return null;

    pendingTaskIds.add(taskId);
    _safeNotify();
    try {
      final updated = await client.incident.releaseTask(
        activeRoom.code,
        me.id!,
        taskId,
      );
      _upsertTask(updated);
      return null;
    } on IncidentException catch (e) {
      return e.message;
    } catch (_) {
      return 'Could not release task.';
    } finally {
      pendingTaskIds.remove(taskId);
      _safeNotify();
    }
  }

  Future<String?> completeTask(int taskId) async {
    final activeRoom = room;
    final me = currentResponder;
    if (activeRoom == null || me == null || me.id == null) return null;
    if (pendingTaskIds.contains(taskId)) return null;

    pendingTaskIds.add(taskId);
    _safeNotify();
    try {
      final updated = await client.incident.completeTask(
        activeRoom.code,
        me.id!,
        taskId,
      );
      _upsertTask(updated);
      return null;
    } on IncidentException catch (e) {
      return e.message;
    } catch (_) {
      return 'Could not complete task.';
    } finally {
      pendingTaskIds.remove(taskId);
      _safeNotify();
    }
  }

  Future<String?> requestBackup(int taskId) async {
    final activeRoom = room;
    final me = currentResponder;
    if (activeRoom == null || me == null || me.id == null) return null;
    if (pendingTaskIds.contains(taskId)) return null;

    pendingTaskIds.add(taskId);
    _safeNotify();
    try {
      final updated = await client.incident.requestBackup(
        activeRoom.code,
        me.id!,
        taskId,
      );
      _upsertTask(updated);
      return null;
    } on IncidentException catch (e) {
      return e.message;
    } catch (_) {
      return 'Could not request backup.';
    } finally {
      pendingTaskIds.remove(taskId);
      _safeNotify();
    }
  }

  Future<String?> takeOverTask(int taskId) async {
    final activeRoom = room;
    final me = currentResponder;
    if (activeRoom == null || me == null || me.id == null) return null;
    if (pendingTaskIds.contains(taskId)) return null;

    pendingTaskIds.add(taskId);
    _safeNotify();
    try {
      final updated = await client.incident.takeOverTask(
        activeRoom.code,
        me.id!,
        taskId,
      );
      _upsertTask(updated);
      return null;
    } on IncidentException catch (e) {
      return e.message;
    } catch (_) {
      return 'Could not take over task.';
    } finally {
      pendingTaskIds.remove(taskId);
      _safeNotify();
    }
  }

  Future<String?> reclaimStaleTask(int taskId) async {
    final activeRoom = room;
    final me = currentResponder;
    if (activeRoom == null || me == null || me.id == null) return null;
    if (pendingTaskIds.contains(taskId)) return null;

    pendingTaskIds.add(taskId);
    _safeNotify();
    try {
      final updated = await client.incident.reclaimStaleTask(
        activeRoom.code,
        me.id!,
        taskId,
      );
      _upsertTask(updated);
      return null;
    } on IncidentException catch (e) {
      return e.message;
    } catch (_) {
      return 'Could not reclaim stale lock.';
    } finally {
      pendingTaskIds.remove(taskId);
      _safeNotify();
    }
  }

  Future<String?> triggerAllClear() async {
    final activeRoom = room;
    final me = currentResponder;
    if (activeRoom == null || me == null || me.id == null) return null;
    if (isResolving) return null;

    isResolving = true;
    _safeNotify();
    try {
      final summary = await client.incident.triggerAllClear(
        activeRoom.code,
        me.id!,
      );
      room = summary.room;
      postMortem = summary;
      responders = List<Responder>.from(summary.responders);
      _stopHeartbeatOnly();
      return null;
    } on IncidentException catch (e) {
      return e.message;
    } catch (_) {
      return 'Could not resolve incident. Please retry.';
    } finally {
      isResolving = false;
      _safeNotify();
    }
  }

  String buildMarkdownSummary() {
    final summary = postMortem;
    if (summary == null) return '';

    final peak = severityPaletteFor(summary.peakSeverity).label;
    final duration = formatDurationCompact(summary.durationSeconds);
    final responderNames = summary.responders
        .map((r) => r.displayName)
        .join(', ');
    final resolvedBy = summary.room.resolvedByName ?? 'Team';

    final buffer = StringBuffer()
      ..writeln('# PulseBoard Post-Mortem: ${summary.room.title}')
      ..writeln()
      ..writeln('- **Room Code:** `${summary.room.code}`')
      ..writeln('- **Status:** All Clear (resolved by $resolvedBy)')
      ..writeln('- **Peak Severity:** $peak')
      ..writeln('- **Total Duration:** $duration')
      ..writeln('- **Severity Shifts:** ${summary.severityChangesCount}')
      ..writeln(
        '- **Tasks Completed:** ${summary.completedTasks} / ${summary.totalTasks}',
      )
      ..writeln('- **Responders:** $responderNames')
      ..writeln()
      ..writeln('## Immutable Timeline');

    for (final event in summary.timeline) {
      buffer.writeln(
        '- `${formatClockTime(event.createdAt)}` — ${event.summary}',
      );
    }

    return buffer.toString();
  }

  // ---------------------------------------------------------------------------
  // Heartbeat, staleness & stream sync
  // ---------------------------------------------------------------------------

  void _startHeartbeat() {
    _stopHeartbeatOnly();

    // Send heartbeats every 8s while active in the war-room.
    _heartbeatTimer = Timer.periodic(heartbeatInterval, (_) async {
      final activeRoom = room;
      final me = currentResponder;
      if (_disposed || isResolved || activeRoom == null || me?.id == null) {
        return;
      }
      try {
        final updated = await client.incident.heartbeat(
          activeRoom.code,
          me!.id!,
        );
        _upsertResponder(updated);
        _safeNotify();
      } catch (_) {
        // Transient network hiccup; next tick will retry.
      }
    });

    // Periodically refresh UI so >15s staleness flips immediately.
    _stalenessTicker = Timer.periodic(const Duration(seconds: 3), (_) {
      if (_disposed || isResolved || !isInRoom) return;
      _safeNotify();
    });
  }

  void _stopHeartbeatOnly() {
    _heartbeatTimer?.cancel();
    _heartbeatTimer = null;
    _stalenessTicker?.cancel();
    _stalenessTicker = null;
  }

  void _stopTimers() {
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _stopHeartbeatOnly();
  }

  void _applySnapshot(RoomSnapshot snapshot) {
    room = snapshot.room;
    currentResponder = snapshot.currentResponder;
    responders = List<Responder>.from(snapshot.responders);
    tasks = List<ActionTask>.from(snapshot.tasks)
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
    timeline = List<TimelineEvent>.from(snapshot.timeline)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    postMortem = null;
  }

  void _startStream(String roomCode) {
    final generation = ++_sessionGeneration;
    _reconnectTimer?.cancel();
    _streamSub?.cancel();

    connectionState = _reconnectAttempt == 0
        ? StreamConnectionState.connecting
        : StreamConnectionState.reconnecting;
    _safeNotify();

    final stream = client.incident.watchRoom(roomCode);
    _streamSub = stream.listen(
      (event) {
        if (_disposed || generation != _sessionGeneration) return;
        _reconnectAttempt = 0;
        if (connectionState != StreamConnectionState.live) {
          connectionState = StreamConnectionState.live;
        }
        _handleRoomEvent(event);
      },
      onError: (_) {
        if (_disposed || generation != _sessionGeneration) return;
        _scheduleReconnect(roomCode, generation);
      },
      onDone: () {
        if (_disposed || generation != _sessionGeneration) return;
        if (isResolved) {
          connectionState = StreamConnectionState.disconnected;
          _safeNotify();
          return;
        }
        _scheduleReconnect(roomCode, generation);
      },
      cancelOnError: true,
    );
  }

  void _scheduleReconnect(String roomCode, int generation) {
    if (_disposed || generation != _sessionGeneration || isResolved) return;
    connectionState = StreamConnectionState.reconnecting;
    _safeNotify();

    _reconnectAttempt++;
    final delaySeconds = _reconnectAttempt <= 1
        ? 1
        : (_reconnectAttempt <= 3 ? 2 : 4);

    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(Duration(seconds: delaySeconds), () async {
      if (_disposed || generation != _sessionGeneration) return;
      final meId = currentResponder?.id;
      if (meId != null) {
        try {
          final snapshot = await client.incident.getRoomSnapshot(
            roomCode,
            meId,
          );
          if (_disposed || generation != _sessionGeneration) return;
          _applySnapshot(snapshot);
          if (snapshot.room.status == RoomStatus.resolved) {
            postMortem = await client.incident.getPostMortem(roomCode);
            connectionState = StreamConnectionState.disconnected;
            _stopHeartbeatOnly();
            _safeNotify();
            return;
          }
        } catch (_) {
          // Stream retry will attempt again.
        }
      }
      _startStream(roomCode);
    });
  }

  void _handleRoomEvent(RoomEvent event) {
    switch (event.type) {
      case RoomEventType.snapshotSync:
        if (event.room != null) {
          room = event.room;
        }
        if (event.postMortem != null) {
          postMortem = event.postMortem;
          _stopHeartbeatOnly();
        }
        break;
      case RoomEventType.severityUpdated:
        if (event.room != null) {
          room = event.room;
        }
        break;
      case RoomEventType.responderUpdated:
        if (event.responder != null) {
          _upsertResponder(event.responder!);
        }
        break;
      case RoomEventType.taskUpdated:
      case RoomEventType.backupRequested:
      case RoomEventType.taskTransferred:
        if (event.task != null) {
          _upsertTask(event.task!);
        }
        break;
      case RoomEventType.timelineAppended:
        if (event.timelineEvent != null) {
          _prependTimeline(event.timelineEvent!);
        }
        break;
      case RoomEventType.incidentResolved:
        if (event.room != null) {
          room = event.room;
        }
        if (event.postMortem != null) {
          postMortem = event.postMortem;
          responders = List<Responder>.from(event.postMortem!.responders);
        }
        _stopHeartbeatOnly();
        break;
    }
    _safeNotify();
  }

  void _upsertResponder(Responder updated) {
    final index = responders.indexWhere((r) => r.id == updated.id);
    if (index >= 0) {
      responders[index] = updated;
    } else {
      responders = <Responder>[...responders, updated];
    }
    responders.sort((a, b) => a.joinedAt.compareTo(b.joinedAt));
    if (currentResponder?.id == updated.id) {
      currentResponder = updated;
    }
  }

  void _upsertTask(ActionTask updated) {
    final index = tasks.indexWhere((t) => t.id == updated.id);
    if (index >= 0) {
      tasks[index] = updated;
    } else {
      tasks = <ActionTask>[...tasks, updated];
    }
    tasks.sort((a, b) => a.createdAt.compareTo(b.createdAt));
  }

  void _prependTimeline(TimelineEvent entry) {
    final exists = entry.id != null && timeline.any((e) => e.id == entry.id);
    if (exists) return;
    timeline = <TimelineEvent>[entry, ...timeline]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  void _safeNotify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _sessionGeneration++;
    _stopTimers();
    _streamSub?.cancel();
    super.dispose();
  }
}
