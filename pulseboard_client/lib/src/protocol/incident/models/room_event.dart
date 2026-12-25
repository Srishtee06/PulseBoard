/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:pulseboard_client/src/protocol/protocol.dart' as _iif0jr15;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../../incident/models/action_task.dart' as _ijo8ftqx;
import '../../incident/models/incident_room.dart' as _ivlto91p;
import '../../incident/models/post_mortem_summary.dart' as _i92qskqb;
import '../../incident/models/responder.dart' as _ivz01bga;
import '../../incident/models/room_event_type.dart' as _ifsntl0d;
import '../../incident/models/timeline_event.dart' as _ihtddqax;

/// Typed real-time event envelope streamed over Serverpod Streams per room.
abstract class RoomEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoomEvent._({
    required this.type,
    this.room,
    this.responder,
    this.task,
    this.timelineEvent,
    this.postMortem,
    required this.emittedAt,
  });

  factory RoomEvent({
    required _ifsntl0d.RoomEventType type,
    _ivlto91p.IncidentRoom? room,
    _ivz01bga.Responder? responder,
    _ijo8ftqx.ActionTask? task,
    _ihtddqax.TimelineEvent? timelineEvent,
    _i92qskqb.PostMortemSummary? postMortem,
    required DateTime emittedAt,
  }) = _RoomEventImpl;

  factory RoomEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomEvent(
      type: _ifsntl0d.RoomEventType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      room: jsonSerialization['room'] == null
          ? null
          : _iif0jr15.Protocol().deserialize<_ivlto91p.IncidentRoom>(
              jsonSerialization['room'],
            ),
      responder: jsonSerialization['responder'] == null
          ? null
          : _iif0jr15.Protocol().deserialize<_ivz01bga.Responder>(
              jsonSerialization['responder'],
            ),
      task: jsonSerialization['task'] == null
          ? null
          : _iif0jr15.Protocol().deserialize<_ijo8ftqx.ActionTask>(
              jsonSerialization['task'],
            ),
      timelineEvent: jsonSerialization['timelineEvent'] == null
          ? null
          : _iif0jr15.Protocol().deserialize<_ihtddqax.TimelineEvent>(
              jsonSerialization['timelineEvent'],
            ),
      postMortem: jsonSerialization['postMortem'] == null
          ? null
          : _iif0jr15.Protocol().deserialize<_i92qskqb.PostMortemSummary>(
              jsonSerialization['postMortem'],
            ),
      emittedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['emittedAt'],
      ),
    );
  }

  /// Discriminator indicating which payload field is populated.
  _ifsntl0d.RoomEventType type;

  /// Updated room payload for severityUpdated / snapshotSync / incidentResolved.
  _ivlto91p.IncidentRoom? room;

  /// Updated responder payload for responderUpdated.
  _ivz01bga.Responder? responder;

  /// Updated task payload for taskUpdated.
  _ijo8ftqx.ActionTask? task;

  /// Newly appended immutable timeline event for timelineAppended.
  _ihtddqax.TimelineEvent? timelineEvent;

  /// Generated summary payload for incidentResolved.
  _i92qskqb.PostMortemSummary? postMortem;

  /// UTC timestamp when the event was emitted by the server.
  DateTime emittedAt;

  /// Returns a shallow copy of this [RoomEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomEvent copyWith({
    _ifsntl0d.RoomEventType? type,
    _ivlto91p.IncidentRoom? room = const _UndefinedRoomEvent$room(),
    _ivz01bga.Responder? responder = const _UndefinedRoomEvent$responder(),
    _ijo8ftqx.ActionTask? task = const _UndefinedRoomEvent$task(),
    _ihtddqax.TimelineEvent? timelineEvent =
        const _UndefinedRoomEvent$timelineEvent(),
    _i92qskqb.PostMortemSummary? postMortem =
        const _UndefinedRoomEvent$postMortem(),
    DateTime? emittedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomEvent',
      'type': type.toJson(),
      if (room != null) 'room': room?.toJson(),
      if (responder != null) 'responder': responder?.toJson(),
      if (task != null) 'task': task?.toJson(),
      if (timelineEvent != null) 'timelineEvent': timelineEvent?.toJson(),
      if (postMortem != null) 'postMortem': postMortem?.toJson(),
      'emittedAt': emittedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomEvent',
      'type': type.toJson(),
      if (room != null) 'room': room?.toJsonForProtocol(),
      if (responder != null) 'responder': responder?.toJsonForProtocol(),
      if (task != null) 'task': task?.toJsonForProtocol(),
      if (timelineEvent != null)
        'timelineEvent': timelineEvent?.toJsonForProtocol(),
      if (postMortem != null) 'postMortem': postMortem?.toJsonForProtocol(),
      'emittedAt': emittedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedRoomEvent$room extends _isc.UndefinedSentinel
    implements _ivlto91p.IncidentRoom {
  const _UndefinedRoomEvent$room();
}

class _UndefinedRoomEvent$responder extends _isc.UndefinedSentinel
    implements _ivz01bga.Responder {
  const _UndefinedRoomEvent$responder();
}

class _UndefinedRoomEvent$task extends _isc.UndefinedSentinel
    implements _ijo8ftqx.ActionTask {
  const _UndefinedRoomEvent$task();
}

class _UndefinedRoomEvent$timelineEvent extends _isc.UndefinedSentinel
    implements _ihtddqax.TimelineEvent {
  const _UndefinedRoomEvent$timelineEvent();
}

class _UndefinedRoomEvent$postMortem extends _isc.UndefinedSentinel
    implements _i92qskqb.PostMortemSummary {
  const _UndefinedRoomEvent$postMortem();
}

class _RoomEventImpl extends RoomEvent {
  _RoomEventImpl({
    required _ifsntl0d.RoomEventType type,
    _ivlto91p.IncidentRoom? room,
    _ivz01bga.Responder? responder,
    _ijo8ftqx.ActionTask? task,
    _ihtddqax.TimelineEvent? timelineEvent,
    _i92qskqb.PostMortemSummary? postMortem,
    required DateTime emittedAt,
  }) : super._(
         type: type,
         room: room,
         responder: responder,
         task: task,
         timelineEvent: timelineEvent,
         postMortem: postMortem,
         emittedAt: emittedAt,
       );

  /// Returns a shallow copy of this [RoomEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomEvent copyWith({
    _ifsntl0d.RoomEventType? type,
    _ivlto91p.IncidentRoom? room = const _UndefinedRoomEvent$room(),
    _ivz01bga.Responder? responder = const _UndefinedRoomEvent$responder(),
    _ijo8ftqx.ActionTask? task = const _UndefinedRoomEvent$task(),
    _ihtddqax.TimelineEvent? timelineEvent =
        const _UndefinedRoomEvent$timelineEvent(),
    _i92qskqb.PostMortemSummary? postMortem =
        const _UndefinedRoomEvent$postMortem(),
    DateTime? emittedAt,
  }) {
    return RoomEvent(
      type: type ?? this.type,
      room: room is _isc.UndefinedSentinel ? this.room?.copyWith() : room,
      responder: responder is _isc.UndefinedSentinel
          ? this.responder?.copyWith()
          : responder,
      task: task is _isc.UndefinedSentinel ? this.task?.copyWith() : task,
      timelineEvent: timelineEvent is _isc.UndefinedSentinel
          ? this.timelineEvent?.copyWith()
          : timelineEvent,
      postMortem: postMortem is _isc.UndefinedSentinel
          ? this.postMortem?.copyWith()
          : postMortem,
      emittedAt: emittedAt ?? this.emittedAt,
    );
  }
}
