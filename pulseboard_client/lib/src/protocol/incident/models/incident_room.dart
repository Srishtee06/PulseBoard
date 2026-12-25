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
import '../../incident/models/room_status.dart' as _iu2o42t1;
import '../../incident/models/severity_level.dart' as _inr3lspu;

/// A live or resolved incident war-room.
abstract class IncidentRoom
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  IncidentRoom._({
    this.id,
    required this.code,
    String? title,
    required this.severity,
    required this.peakSeverity,
    required this.status,
    DateTime? createdAt,
    required this.createdByName,
    this.resolvedAt,
    this.resolvedByName,
  }) : title = title ?? 'Live Incident',
       createdAt = createdAt ?? DateTime.now();

  factory IncidentRoom({
    int? id,
    required String code,
    String? title,
    required _inr3lspu.SeverityLevel severity,
    required _inr3lspu.SeverityLevel peakSeverity,
    required _iu2o42t1.RoomStatus status,
    DateTime? createdAt,
    required String createdByName,
    DateTime? resolvedAt,
    String? resolvedByName,
  }) = _IncidentRoomImpl;

  factory IncidentRoom.fromJson(Map<String, dynamic> jsonSerialization) {
    return IncidentRoom(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      title: jsonSerialization['title'] as String?,
      severity: _inr3lspu.SeverityLevel.fromJson(
        (jsonSerialization['severity'] as String),
      ),
      peakSeverity: _inr3lspu.SeverityLevel.fromJson(
        (jsonSerialization['peakSeverity'] as String),
      ),
      status: _iu2o42t1.RoomStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      createdByName: jsonSerialization['createdByName'] as String,
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['resolvedAt'],
            ),
      resolvedByName: jsonSerialization['resolvedByName'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Unique 4-digit room code prefixed with INC- (e.g., INC-4021).
  String code;

  /// Concise title describing the incident.
  String title;

  /// Current active severity level.
  _inr3lspu.SeverityLevel severity;

  /// Highest severity reached during the incident lifecycle.
  _inr3lspu.SeverityLevel peakSeverity;

  /// Current lifecycle status (active or resolved).
  _iu2o42t1.RoomStatus status;

  /// When the incident room was created (UTC).
  DateTime createdAt;

  /// Display name of the responder who started the room.
  String createdByName;

  /// When the incident was marked All Clear (UTC).
  DateTime? resolvedAt;

  /// Display name of the responder who triggered All Clear.
  String? resolvedByName;

  /// Returns a shallow copy of this [IncidentRoom]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  IncidentRoom copyWith({
    int? id,
    String? code,
    String? title,
    _inr3lspu.SeverityLevel? severity,
    _inr3lspu.SeverityLevel? peakSeverity,
    _iu2o42t1.RoomStatus? status,
    DateTime? createdAt,
    String? createdByName,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
    String? resolvedByName,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IncidentRoom',
      if (id != null) 'id': id,
      'code': code,
      'title': title,
      'severity': severity.toJson(),
      'peakSeverity': peakSeverity.toJson(),
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'createdByName': createdByName,
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      if (resolvedByName != null) 'resolvedByName': resolvedByName,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'IncidentRoom',
      if (id != null) 'id': id,
      'code': code,
      'title': title,
      'severity': severity.toJson(),
      'peakSeverity': peakSeverity.toJson(),
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'createdByName': createdByName,
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      if (resolvedByName != null) 'resolvedByName': resolvedByName,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _IncidentRoomImpl extends IncidentRoom {
  _IncidentRoomImpl({
    int? id,
    required String code,
    String? title,
    required _inr3lspu.SeverityLevel severity,
    required _inr3lspu.SeverityLevel peakSeverity,
    required _iu2o42t1.RoomStatus status,
    DateTime? createdAt,
    required String createdByName,
    DateTime? resolvedAt,
    String? resolvedByName,
  }) : super._(
         id: id,
         code: code,
         title: title,
         severity: severity,
         peakSeverity: peakSeverity,
         status: status,
         createdAt: createdAt,
         createdByName: createdByName,
         resolvedAt: resolvedAt,
         resolvedByName: resolvedByName,
       );

  /// Returns a shallow copy of this [IncidentRoom]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  IncidentRoom copyWith({
    Object? id = _Undefined,
    String? code,
    String? title,
    _inr3lspu.SeverityLevel? severity,
    _inr3lspu.SeverityLevel? peakSeverity,
    _iu2o42t1.RoomStatus? status,
    DateTime? createdAt,
    String? createdByName,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
    Object? resolvedByName = _Undefined,
  }) {
    return IncidentRoom(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      title: title ?? this.title,
      severity: severity ?? this.severity,
      peakSeverity: peakSeverity ?? this.peakSeverity,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      createdByName: createdByName ?? this.createdByName,
      resolvedAt: resolvedAt is _isc.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
      resolvedByName: resolvedByName is String?
          ? resolvedByName
          : this.resolvedByName,
    );
  }
}
