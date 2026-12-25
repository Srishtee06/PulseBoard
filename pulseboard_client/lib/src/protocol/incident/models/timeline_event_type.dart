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

/// Type of immutable audit timeline entry.
enum TimelineEventType implements _isc.SerializableModel {
  roomCreated,
  responderJoined,
  severityChanged,
  taskCreated,
  taskClaimed,
  taskReleased,
  taskCompleted,
  backupRequested,
  taskTransferred,
  staleLockReclaimed,
  presenceChanged,
  allClear;

  static TimelineEventType fromJson(String name) {
    switch (name) {
      case 'roomCreated':
        return TimelineEventType.roomCreated;
      case 'responderJoined':
        return TimelineEventType.responderJoined;
      case 'severityChanged':
        return TimelineEventType.severityChanged;
      case 'taskCreated':
        return TimelineEventType.taskCreated;
      case 'taskClaimed':
        return TimelineEventType.taskClaimed;
      case 'taskReleased':
        return TimelineEventType.taskReleased;
      case 'taskCompleted':
        return TimelineEventType.taskCompleted;
      case 'backupRequested':
        return TimelineEventType.backupRequested;
      case 'taskTransferred':
        return TimelineEventType.taskTransferred;
      case 'staleLockReclaimed':
        return TimelineEventType.staleLockReclaimed;
      case 'presenceChanged':
        return TimelineEventType.presenceChanged;
      case 'allClear':
        return TimelineEventType.allClear;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "TimelineEventType"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
