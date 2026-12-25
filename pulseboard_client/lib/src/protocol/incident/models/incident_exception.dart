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

/// Serializable error thrown by IncidentEndpoint for expected validation and state conflicts.
abstract class IncidentException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  IncidentException._({
    required this.message,
    required this.code,
  });

  factory IncidentException({
    required String message,
    required String code,
  }) = _IncidentExceptionImpl;

  factory IncidentException.fromJson(Map<String, dynamic> jsonSerialization) {
    return IncidentException(
      message: jsonSerialization['message'] as String,
      code: jsonSerialization['code'] as String,
    );
  }

  /// Human-readable message suitable for displaying in the UI.
  String message;

  /// Machine-readable error code (e.g., room_not_found, room_resolved, invalid_input).
  String code;

  /// Returns a shallow copy of this [IncidentException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  IncidentException copyWith({
    String? message,
    String? code,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IncidentException',
      'message': message,
      'code': code,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'IncidentException',
      'message': message,
      'code': code,
    };
  }

  @override
  String toString() {
    return 'IncidentException(message: $message, code: $code)';
  }
}

class _IncidentExceptionImpl extends IncidentException {
  _IncidentExceptionImpl({
    required String message,
    required String code,
  }) : super._(
         message: message,
         code: code,
       );

  /// Returns a shallow copy of this [IncidentException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  IncidentException copyWith({
    String? message,
    String? code,
  }) {
    return IncidentException(
      message: message ?? this.message,
      code: code ?? this.code,
    );
  }
}
