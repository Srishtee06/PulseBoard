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

/// Explicit result of an atomic claimTask mutex attempt.
abstract class ClaimTaskResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ClaimTaskResult._({
    required this.acquired,
    required this.task,
    this.conflictMessage,
  });

  factory ClaimTaskResult({
    required bool acquired,
    required _ijo8ftqx.ActionTask task,
    String? conflictMessage,
  }) = _ClaimTaskResultImpl;

  factory ClaimTaskResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return ClaimTaskResult(
      acquired: _isc.BoolJsonExtension.fromJson(jsonSerialization['acquired']),
      task: _iif0jr15.Protocol().deserialize<_ijo8ftqx.ActionTask>(
        jsonSerialization['task'],
      ),
      conflictMessage: jsonSerialization['conflictMessage'] as String?,
    );
  }

  /// True if the caller acquired the lock; false if another responder won or task is not open.
  bool acquired;

  /// Authoritative task row after the atomic operation.
  _ijo8ftqx.ActionTask task;

  /// Optional human-readable conflict message when acquired is false.
  String? conflictMessage;

  /// Returns a shallow copy of this [ClaimTaskResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ClaimTaskResult copyWith({
    bool? acquired,
    _ijo8ftqx.ActionTask? task,
    String? conflictMessage,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ClaimTaskResult',
      'acquired': acquired,
      'task': task.toJson(),
      if (conflictMessage != null) 'conflictMessage': conflictMessage,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ClaimTaskResult',
      'acquired': acquired,
      'task': task.toJsonForProtocol(),
      if (conflictMessage != null) 'conflictMessage': conflictMessage,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ClaimTaskResultImpl extends ClaimTaskResult {
  _ClaimTaskResultImpl({
    required bool acquired,
    required _ijo8ftqx.ActionTask task,
    String? conflictMessage,
  }) : super._(
         acquired: acquired,
         task: task,
         conflictMessage: conflictMessage,
       );

  /// Returns a shallow copy of this [ClaimTaskResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ClaimTaskResult copyWith({
    bool? acquired,
    _ijo8ftqx.ActionTask? task,
    Object? conflictMessage = _Undefined,
  }) {
    return ClaimTaskResult(
      acquired: acquired ?? this.acquired,
      task: task ?? this.task.copyWith(),
      conflictMessage: conflictMessage is String?
          ? conflictMessage
          : this.conflictMessage,
    );
  }
}
