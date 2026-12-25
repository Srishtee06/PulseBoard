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
import '../../incident/models/incident_room.dart' as _ivlto91p;
import '../../incident/models/responder.dart' as _ivz01bga;
import '../../incident/models/severity_level.dart' as _inr3lspu;
import '../../incident/models/timeline_event.dart' as _ihtddqax;

/// Generated post-mortem summary once an incident is marked All Clear.
abstract class PostMortemSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PostMortemSummary._({
    required this.room,
    required this.durationSeconds,
    required this.peakSeverity,
    required this.severityChangesCount,
    required this.totalTasks,
    required this.completedTasks,
    required this.responders,
    required this.timeline,
  });

  factory PostMortemSummary({
    required _ivlto91p.IncidentRoom room,
    required int durationSeconds,
    required _inr3lspu.SeverityLevel peakSeverity,
    required int severityChangesCount,
    required int totalTasks,
    required int completedTasks,
    required List<_ivz01bga.Responder> responders,
    required List<_ihtddqax.TimelineEvent> timeline,
  }) = _PostMortemSummaryImpl;

  factory PostMortemSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return PostMortemSummary(
      room: _iif0jr15.Protocol().deserialize<_ivlto91p.IncidentRoom>(
        jsonSerialization['room'],
      ),
      durationSeconds: jsonSerialization['durationSeconds'] as int,
      peakSeverity: _inr3lspu.SeverityLevel.fromJson(
        (jsonSerialization['peakSeverity'] as String),
      ),
      severityChangesCount: jsonSerialization['severityChangesCount'] as int,
      totalTasks: jsonSerialization['totalTasks'] as int,
      completedTasks: jsonSerialization['completedTasks'] as int,
      responders: _iif0jr15.Protocol().deserialize<List<_ivz01bga.Responder>>(
        jsonSerialization['responders'],
      ),
      timeline: _iif0jr15.Protocol().deserialize<List<_ihtddqax.TimelineEvent>>(
        jsonSerialization['timeline'],
      ),
    );
  }

  /// The resolved incident room record.
  _ivlto91p.IncidentRoom room;

  /// Total incident duration in seconds from creation to resolution.
  int durationSeconds;

  /// Highest severity reached during the incident.
  _inr3lspu.SeverityLevel peakSeverity;

  /// Number of severity transitions recorded.
  int severityChangesCount;

  /// Total number of action tasks created in the room.
  int totalTasks;

  /// Number of action tasks completed.
  int completedTasks;

  /// All responders who participated.
  List<_ivz01bga.Responder> responders;

  /// Chronological immutable audit timeline (oldest first).
  List<_ihtddqax.TimelineEvent> timeline;

  /// Returns a shallow copy of this [PostMortemSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PostMortemSummary copyWith({
    _ivlto91p.IncidentRoom? room,
    int? durationSeconds,
    _inr3lspu.SeverityLevel? peakSeverity,
    int? severityChangesCount,
    int? totalTasks,
    int? completedTasks,
    List<_ivz01bga.Responder>? responders,
    List<_ihtddqax.TimelineEvent>? timeline,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PostMortemSummary',
      'room': room.toJson(),
      'durationSeconds': durationSeconds,
      'peakSeverity': peakSeverity.toJson(),
      'severityChangesCount': severityChangesCount,
      'totalTasks': totalTasks,
      'completedTasks': completedTasks,
      'responders': responders.toJson(valueToJson: (v) => v.toJson()),
      'timeline': timeline.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PostMortemSummary',
      'room': room.toJsonForProtocol(),
      'durationSeconds': durationSeconds,
      'peakSeverity': peakSeverity.toJson(),
      'severityChangesCount': severityChangesCount,
      'totalTasks': totalTasks,
      'completedTasks': completedTasks,
      'responders': responders.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'timeline': timeline.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PostMortemSummaryImpl extends PostMortemSummary {
  _PostMortemSummaryImpl({
    required _ivlto91p.IncidentRoom room,
    required int durationSeconds,
    required _inr3lspu.SeverityLevel peakSeverity,
    required int severityChangesCount,
    required int totalTasks,
    required int completedTasks,
    required List<_ivz01bga.Responder> responders,
    required List<_ihtddqax.TimelineEvent> timeline,
  }) : super._(
         room: room,
         durationSeconds: durationSeconds,
         peakSeverity: peakSeverity,
         severityChangesCount: severityChangesCount,
         totalTasks: totalTasks,
         completedTasks: completedTasks,
         responders: responders,
         timeline: timeline,
       );

  /// Returns a shallow copy of this [PostMortemSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PostMortemSummary copyWith({
    _ivlto91p.IncidentRoom? room,
    int? durationSeconds,
    _inr3lspu.SeverityLevel? peakSeverity,
    int? severityChangesCount,
    int? totalTasks,
    int? completedTasks,
    List<_ivz01bga.Responder>? responders,
    List<_ihtddqax.TimelineEvent>? timeline,
  }) {
    return PostMortemSummary(
      room: room ?? this.room.copyWith(),
      durationSeconds: durationSeconds ?? this.durationSeconds,
      peakSeverity: peakSeverity ?? this.peakSeverity,
      severityChangesCount: severityChangesCount ?? this.severityChangesCount,
      totalTasks: totalTasks ?? this.totalTasks,
      completedTasks: completedTasks ?? this.completedTasks,
      responders:
          responders ?? this.responders.map((e0) => e0.copyWith()).toList(),
      timeline: timeline ?? this.timeline.map((e0) => e0.copyWith()).toList(),
    );
  }
}
