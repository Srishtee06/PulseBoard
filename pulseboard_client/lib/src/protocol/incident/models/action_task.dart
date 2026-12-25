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
import '../../incident/models/task_status.dart' as _ilqw68yw;

/// A claimable action item in the war-room queue with mutex ownership.
abstract class ActionTask
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ActionTask._({
    this.id,
    required this.roomId,
    required this.title,
    required this.status,
    this.claimedById,
    this.claimedByName,
    this.claimedAt,
    bool? backupRequested,
    this.backupRequestedAt,
    this.completedAt,
    DateTime? createdAt,
  }) : backupRequested = backupRequested ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory ActionTask({
    int? id,
    required int roomId,
    required String title,
    required _ilqw68yw.TaskStatus status,
    int? claimedById,
    String? claimedByName,
    DateTime? claimedAt,
    bool? backupRequested,
    DateTime? backupRequestedAt,
    DateTime? completedAt,
    DateTime? createdAt,
  }) = _ActionTaskImpl;

  factory ActionTask.fromJson(Map<String, dynamic> jsonSerialization) {
    return ActionTask(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      title: jsonSerialization['title'] as String,
      status: _ilqw68yw.TaskStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      claimedById: jsonSerialization['claimedById'] as int?,
      claimedByName: jsonSerialization['claimedByName'] as String?,
      claimedAt: jsonSerialization['claimedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['claimedAt']),
      backupRequested: jsonSerialization['backupRequested'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['backupRequested'],
            ),
      backupRequestedAt: jsonSerialization['backupRequestedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['backupRequestedAt'],
            ),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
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

  /// Actionable task description.
  String title;

  /// Execution status (open, claimed, or completed).
  _ilqw68yw.TaskStatus status;

  /// Nullable foreign key to the responder currently holding the lock.
  int? claimedById;

  /// Denormalized holder name for fast rendering and post-mortem snapshots.
  String? claimedByName;

  /// Timestamp when the task lock was acquired (UTC).
  DateTime? claimedAt;

  /// True when the current holder requested backup / handoff on this task.
  bool backupRequested;

  /// Timestamp when backup was requested (UTC).
  DateTime? backupRequestedAt;

  /// Timestamp when the task was marked completed (UTC).
  DateTime? completedAt;

  /// Timestamp when the task was created (UTC).
  DateTime createdAt;

  /// Returns a shallow copy of this [ActionTask]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ActionTask copyWith({
    int? id,
    int? roomId,
    String? title,
    _ilqw68yw.TaskStatus? status,
    int? claimedById,
    String? claimedByName,
    DateTime? claimedAt = const _isc.$UndefinedDateTime(),
    bool? backupRequested,
    DateTime? backupRequestedAt = const _isc.$UndefinedDateTime(),
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ActionTask',
      if (id != null) 'id': id,
      'roomId': roomId,
      'title': title,
      'status': status.toJson(),
      if (claimedById != null) 'claimedById': claimedById,
      if (claimedByName != null) 'claimedByName': claimedByName,
      if (claimedAt != null) 'claimedAt': claimedAt?.toJson(),
      'backupRequested': backupRequested,
      if (backupRequestedAt != null)
        'backupRequestedAt': backupRequestedAt?.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ActionTask',
      if (id != null) 'id': id,
      'roomId': roomId,
      'title': title,
      'status': status.toJson(),
      if (claimedById != null) 'claimedById': claimedById,
      if (claimedByName != null) 'claimedByName': claimedByName,
      if (claimedAt != null) 'claimedAt': claimedAt?.toJson(),
      'backupRequested': backupRequested,
      if (backupRequestedAt != null)
        'backupRequestedAt': backupRequestedAt?.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ActionTaskImpl extends ActionTask {
  _ActionTaskImpl({
    int? id,
    required int roomId,
    required String title,
    required _ilqw68yw.TaskStatus status,
    int? claimedById,
    String? claimedByName,
    DateTime? claimedAt,
    bool? backupRequested,
    DateTime? backupRequestedAt,
    DateTime? completedAt,
    DateTime? createdAt,
  }) : super._(
         id: id,
         roomId: roomId,
         title: title,
         status: status,
         claimedById: claimedById,
         claimedByName: claimedByName,
         claimedAt: claimedAt,
         backupRequested: backupRequested,
         backupRequestedAt: backupRequestedAt,
         completedAt: completedAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ActionTask]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ActionTask copyWith({
    Object? id = _Undefined,
    int? roomId,
    String? title,
    _ilqw68yw.TaskStatus? status,
    Object? claimedById = _Undefined,
    Object? claimedByName = _Undefined,
    DateTime? claimedAt = const _isc.$UndefinedDateTime(),
    bool? backupRequested,
    DateTime? backupRequestedAt = const _isc.$UndefinedDateTime(),
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  }) {
    return ActionTask(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      title: title ?? this.title,
      status: status ?? this.status,
      claimedById: claimedById is int? ? claimedById : this.claimedById,
      claimedByName: claimedByName is String?
          ? claimedByName
          : this.claimedByName,
      claimedAt: claimedAt is _isc.UndefinedSentinel
          ? this.claimedAt
          : claimedAt,
      backupRequested: backupRequested ?? this.backupRequested,
      backupRequestedAt: backupRequestedAt is _isc.UndefinedSentinel
          ? this.backupRequestedAt
          : backupRequestedAt,
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
