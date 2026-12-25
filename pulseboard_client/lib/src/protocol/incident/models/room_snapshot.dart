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
import '../../incident/models/responder.dart' as _ivz01bga;
import '../../incident/models/timeline_event.dart' as _ihtddqax;

/// Initial full state snapshot returned when creating or joining a room.
abstract class RoomSnapshot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoomSnapshot._({
    required this.room,
    required this.currentResponder,
    required this.responders,
    required this.tasks,
    required this.timeline,
  });

  factory RoomSnapshot({
    required _ivlto91p.IncidentRoom room,
    required _ivz01bga.Responder currentResponder,
    required List<_ivz01bga.Responder> responders,
    required List<_ijo8ftqx.ActionTask> tasks,
    required List<_ihtddqax.TimelineEvent> timeline,
  }) = _RoomSnapshotImpl;

  factory RoomSnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomSnapshot(
      room: _iif0jr15.Protocol().deserialize<_ivlto91p.IncidentRoom>(
        jsonSerialization['room'],
      ),
      currentResponder: _iif0jr15.Protocol().deserialize<_ivz01bga.Responder>(
        jsonSerialization['currentResponder'],
      ),
      responders: _iif0jr15.Protocol().deserialize<List<_ivz01bga.Responder>>(
        jsonSerialization['responders'],
      ),
      tasks: _iif0jr15.Protocol().deserialize<List<_ijo8ftqx.ActionTask>>(
        jsonSerialization['tasks'],
      ),
      timeline: _iif0jr15.Protocol().deserialize<List<_ihtddqax.TimelineEvent>>(
        jsonSerialization['timeline'],
      ),
    );
  }

  /// The incident room metadata.
  _ivlto91p.IncidentRoom room;

  /// The responder record for the caller.
  _ivz01bga.Responder currentResponder;

  /// All responders currently in the room.
  List<_ivz01bga.Responder> responders;

  /// Ordered list of action tasks in the room.
  List<_ijo8ftqx.ActionTask> tasks;

  /// Immutable audit timeline entries (newest first).
  List<_ihtddqax.TimelineEvent> timeline;

  /// Returns a shallow copy of this [RoomSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomSnapshot copyWith({
    _ivlto91p.IncidentRoom? room,
    _ivz01bga.Responder? currentResponder,
    List<_ivz01bga.Responder>? responders,
    List<_ijo8ftqx.ActionTask>? tasks,
    List<_ihtddqax.TimelineEvent>? timeline,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomSnapshot',
      'room': room.toJson(),
      'currentResponder': currentResponder.toJson(),
      'responders': responders.toJson(valueToJson: (v) => v.toJson()),
      'tasks': tasks.toJson(valueToJson: (v) => v.toJson()),
      'timeline': timeline.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomSnapshot',
      'room': room.toJsonForProtocol(),
      'currentResponder': currentResponder.toJsonForProtocol(),
      'responders': responders.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'tasks': tasks.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'timeline': timeline.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RoomSnapshotImpl extends RoomSnapshot {
  _RoomSnapshotImpl({
    required _ivlto91p.IncidentRoom room,
    required _ivz01bga.Responder currentResponder,
    required List<_ivz01bga.Responder> responders,
    required List<_ijo8ftqx.ActionTask> tasks,
    required List<_ihtddqax.TimelineEvent> timeline,
  }) : super._(
         room: room,
         currentResponder: currentResponder,
         responders: responders,
         tasks: tasks,
         timeline: timeline,
       );

  /// Returns a shallow copy of this [RoomSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomSnapshot copyWith({
    _ivlto91p.IncidentRoom? room,
    _ivz01bga.Responder? currentResponder,
    List<_ivz01bga.Responder>? responders,
    List<_ijo8ftqx.ActionTask>? tasks,
    List<_ihtddqax.TimelineEvent>? timeline,
  }) {
    return RoomSnapshot(
      room: room ?? this.room.copyWith(),
      currentResponder: currentResponder ?? this.currentResponder.copyWith(),
      responders:
          responders ?? this.responders.map((e0) => e0.copyWith()).toList(),
      tasks: tasks ?? this.tasks.map((e0) => e0.copyWith()).toList(),
      timeline: timeline ?? this.timeline.map((e0) => e0.copyWith()).toList(),
    );
  }
}
