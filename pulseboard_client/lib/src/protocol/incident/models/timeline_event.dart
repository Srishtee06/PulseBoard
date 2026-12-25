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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../../incident/models/timeline_event_type.dart' as _isctyamk;

/// Immutable append-only audit log entry for an incident room.
abstract class TimelineEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TimelineEvent._({
    this.id,
    required this.roomId,
    required this.eventType,
    required this.actorName,
    required this.summary,
    this.previousValue,
    this.newValue,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory TimelineEvent({
    int? id,
    required int roomId,
    required _isctyamk.TimelineEventType eventType,
    required String actorName,
    required String summary,
    String? previousValue,
    String? newValue,
    DateTime? createdAt,
  }) = _TimelineEventImpl;

  factory TimelineEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return TimelineEvent(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      eventType: _isctyamk.TimelineEventType.fromJson(
        (jsonSerialization['eventType'] as String),
      ),
      actorName: jsonSerialization['actorName'] as String,
      summary: jsonSerialization['summary'] as String,
      previousValue: jsonSerialization['previousValue'] as String?,
      newValue: jsonSerialization['newValue'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Foreign key referencing the incident room.
  int roomId;

  /// Event category.
  _isctyamk.TimelineEventType eventType;

  /// Display name of the responder who triggered this event.
  String actorName;

  /// Plain-English summary of what changed.
  String summary;

  /// Optional previous state value (e.g., SEV-3).
  String? previousValue;

  /// Optional new state value (e.g., SEV-1).
  String? newValue;

  /// Timestamp when the event was recorded (UTC).
  DateTime createdAt;

  /// Returns a shallow copy of this [TimelineEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TimelineEvent copyWith({
    int? id,
    int? roomId,
    _isctyamk.TimelineEventType? eventType,
    String? actorName,
    String? summary,
    String? previousValue,
    String? newValue,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TimelineEvent',
      if (id != null) 'id': id,
      'roomId': roomId,
      'eventType': eventType.toJson(),
      'actorName': actorName,
      'summary': summary,
      if (previousValue != null) 'previousValue': previousValue,
      if (newValue != null) 'newValue': newValue,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TimelineEvent',
      if (id != null) 'id': id,
      'roomId': roomId,
      'eventType': eventType.toJson(),
      'actorName': actorName,
      'summary': summary,
      if (previousValue != null) 'previousValue': previousValue,
      if (newValue != null) 'newValue': newValue,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TimelineEventImpl extends TimelineEvent {
  _TimelineEventImpl({
    int? id,
    required int roomId,
    required _isctyamk.TimelineEventType eventType,
    required String actorName,
    required String summary,
    String? previousValue,
    String? newValue,
    DateTime? createdAt,
  }) : super._(
         id: id,
         roomId: roomId,
         eventType: eventType,
         actorName: actorName,
         summary: summary,
         previousValue: previousValue,
         newValue: newValue,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [TimelineEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TimelineEvent copyWith({
    Object? id = _Undefined,
    int? roomId,
    _isctyamk.TimelineEventType? eventType,
    String? actorName,
    String? summary,
    Object? previousValue = _Undefined,
    Object? newValue = _Undefined,
    DateTime? createdAt,
  }) {
    return TimelineEvent(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      eventType: eventType ?? this.eventType,
      actorName: actorName ?? this.actorName,
      summary: summary ?? this.summary,
      previousValue: previousValue is String?
          ? previousValue
          : this.previousValue,
      newValue: newValue is String? ? newValue : this.newValue,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
