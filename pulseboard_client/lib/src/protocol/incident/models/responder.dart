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
import '../../incident/models/presence_status.dart' as _iys20epr;

/// A responder actively participating in an incident room.
abstract class Responder
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Responder._({
    this.id,
    required this.roomId,
    required this.displayName,
    required this.presence,
    required this.avatarColorHex,
    DateTime? joinedAt,
    DateTime? lastSeenAt,
  }) : joinedAt = joinedAt ?? DateTime.now(),
       lastSeenAt = lastSeenAt ?? DateTime.now();

  factory Responder({
    int? id,
    required int roomId,
    required String displayName,
    required _iys20epr.PresenceStatus presence,
    required String avatarColorHex,
    DateTime? joinedAt,
    DateTime? lastSeenAt,
  }) = _ResponderImpl;

  factory Responder.fromJson(Map<String, dynamic> jsonSerialization) {
    return Responder(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      displayName: jsonSerialization['displayName'] as String,
      presence: _iys20epr.PresenceStatus.fromJson(
        (jsonSerialization['presence'] as String),
      ),
      avatarColorHex: jsonSerialization['avatarColorHex'] as String,
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
      lastSeenAt: jsonSerialization['lastSeenAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastSeenAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Foreign key referencing the incident room.
  int roomId;

  /// Responder display name within the room.
  String displayName;

  /// Current live presence status.
  _iys20epr.PresenceStatus presence;

  /// Deterministic hex color used for avatar initials.
  String avatarColorHex;

  /// When the responder first joined the room (UTC).
  DateTime joinedAt;

  /// Last activity timestamp for the responder (UTC).
  DateTime lastSeenAt;

  /// Returns a shallow copy of this [Responder]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Responder copyWith({
    int? id,
    int? roomId,
    String? displayName,
    _iys20epr.PresenceStatus? presence,
    String? avatarColorHex,
    DateTime? joinedAt,
    DateTime? lastSeenAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Responder',
      if (id != null) 'id': id,
      'roomId': roomId,
      'displayName': displayName,
      'presence': presence.toJson(),
      'avatarColorHex': avatarColorHex,
      'joinedAt': joinedAt.toJson(),
      'lastSeenAt': lastSeenAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Responder',
      if (id != null) 'id': id,
      'roomId': roomId,
      'displayName': displayName,
      'presence': presence.toJson(),
      'avatarColorHex': avatarColorHex,
      'joinedAt': joinedAt.toJson(),
      'lastSeenAt': lastSeenAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ResponderImpl extends Responder {
  _ResponderImpl({
    int? id,
    required int roomId,
    required String displayName,
    required _iys20epr.PresenceStatus presence,
    required String avatarColorHex,
    DateTime? joinedAt,
    DateTime? lastSeenAt,
  }) : super._(
         id: id,
         roomId: roomId,
         displayName: displayName,
         presence: presence,
         avatarColorHex: avatarColorHex,
         joinedAt: joinedAt,
         lastSeenAt: lastSeenAt,
       );

  /// Returns a shallow copy of this [Responder]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Responder copyWith({
    Object? id = _Undefined,
    int? roomId,
    String? displayName,
    _iys20epr.PresenceStatus? presence,
    String? avatarColorHex,
    DateTime? joinedAt,
    DateTime? lastSeenAt,
  }) {
    return Responder(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      displayName: displayName ?? this.displayName,
      presence: presence ?? this.presence,
      avatarColorHex: avatarColorHex ?? this.avatarColorHex,
      joinedAt: joinedAt ?? this.joinedAt,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
    );
  }
}
