/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'incident/models/action_task.dart' as _ijslc0sa;
import 'incident/models/claim_task_result.dart' as _ivyypu1m;
import 'incident/models/incident_exception.dart' as _i3293i8z;
import 'incident/models/incident_room.dart' as _irhkd29k;
import 'incident/models/playbook_template.dart' as _i6xvrivn;
import 'incident/models/post_mortem_summary.dart' as _i5cfxyyf;
import 'incident/models/presence_status.dart' as _ih5zyg1b;
import 'incident/models/responder.dart' as _icn3dxmm;
import 'incident/models/room_event.dart' as _iexl5jed;
import 'incident/models/room_event_type.dart' as _iibjshgq;
import 'incident/models/room_snapshot.dart' as _ibiw16uw;
import 'incident/models/room_status.dart' as _itzozd2h;
import 'incident/models/severity_level.dart' as _if75t1d3;
import 'incident/models/task_status.dart' as _ikb9llii;
import 'incident/models/timeline_event.dart' as _ixa5vqt3;
import 'incident/models/timeline_event_type.dart' as _i4hak2d8;
export 'greetings/greeting.dart';
export 'incident/models/action_task.dart';
export 'incident/models/claim_task_result.dart';
export 'incident/models/incident_exception.dart';
export 'incident/models/incident_room.dart';
export 'incident/models/playbook_template.dart';
export 'incident/models/post_mortem_summary.dart';
export 'incident/models/presence_status.dart';
export 'incident/models/responder.dart';
export 'incident/models/room_event.dart';
export 'incident/models/room_event_type.dart';
export 'incident/models/room_snapshot.dart';
export 'incident/models/room_status.dart';
export 'incident/models/severity_level.dart';
export 'incident/models/task_status.dart';
export 'incident/models/timeline_event.dart';
export 'incident/models/timeline_event_type.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_ijslc0sa.ActionTask>,
          _is.getType<_ivyypu1m.ClaimTaskResult>,
          _is.getType<_i3293i8z.IncidentException>,
          _is.getType<_irhkd29k.IncidentRoom>,
          _is.getType<_i6xvrivn.PlaybookTemplate>,
          _is.getType<_i5cfxyyf.PostMortemSummary>,
          _is.getType<_ih5zyg1b.PresenceStatus>,
          _is.getType<_icn3dxmm.Responder>,
          _is.getType<_iexl5jed.RoomEvent>,
          _is.getType<_iibjshgq.RoomEventType>,
          _is.getType<_ibiw16uw.RoomSnapshot>,
          _is.getType<_itzozd2h.RoomStatus>,
          _is.getType<_if75t1d3.SeverityLevel>,
          _is.getType<_ikb9llii.TaskStatus>,
          _is.getType<_ixa5vqt3.TimelineEvent>,
          _is.getType<_i4hak2d8.TimelineEventType>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_ijslc0sa.ActionTask?>,
          _is.getType<_ivyypu1m.ClaimTaskResult?>,
          _is.getType<_i3293i8z.IncidentException?>,
          _is.getType<_irhkd29k.IncidentRoom?>,
          _is.getType<_i6xvrivn.PlaybookTemplate?>,
          _is.getType<_i5cfxyyf.PostMortemSummary?>,
          _is.getType<_ih5zyg1b.PresenceStatus?>,
          _is.getType<_icn3dxmm.Responder?>,
          _is.getType<_iexl5jed.RoomEvent?>,
          _is.getType<_iibjshgq.RoomEventType?>,
          _is.getType<_ibiw16uw.RoomSnapshot?>,
          _is.getType<_itzozd2h.RoomStatus?>,
          _is.getType<_if75t1d3.SeverityLevel?>,
          _is.getType<_ikb9llii.TaskStatus?>,
          _is.getType<_ixa5vqt3.TimelineEvent?>,
          _is.getType<_i4hak2d8.TimelineEventType?>,
          _is.getType<List<_icn3dxmm.Responder>>,
          _is.getType<List<_ixa5vqt3.TimelineEvent>>,
          _is.getType<List<_ijslc0sa.ActionTask>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'Greeting',
          'ActionTask',
          'ClaimTaskResult',
          'IncidentException',
          'IncidentRoom',
          'PlaybookTemplate',
          'PostMortemSummary',
          'PresenceStatus',
          'Responder',
          'RoomEvent',
          'RoomEventType',
          'RoomSnapshot',
          'RoomStatus',
          'SeverityLevel',
          'TaskStatus',
          'TimelineEvent',
          'TimelineEventType',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'action_task',
      dartName: 'ActionTask',
      schema: 'public',
      module: 'pulseboard',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:TaskStatus',
        ),
        _isp.ColumnDefinition(
          name: 'claimedById',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'claimedByName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'claimedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'backupRequested',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'backupRequestedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'completedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'action_task_fk_0',
          columns: ['roomId'],
          referenceTable: 'incident_room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'action_task_fk_1',
          columns: ['claimedById'],
          referenceTable: 'responder',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'action_task_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'incident_room',
      dartName: 'IncidentRoom',
      schema: 'public',
      module: 'pulseboard',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'Live Incident\'',
        ),
        _isp.ColumnDefinition(
          name: 'severity',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:SeverityLevel',
        ),
        _isp.ColumnDefinition(
          name: 'peakSeverity',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:SeverityLevel',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RoomStatus',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'createdByName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'resolvedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'resolvedByName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'incident_room__code__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'responder',
      dartName: 'Responder',
      schema: 'public',
      module: 'pulseboard',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'presence',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:PresenceStatus',
        ),
        _isp.ColumnDefinition(
          name: 'avatarColorHex',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'joinedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'lastSeenAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'responder_fk_0',
          columns: ['roomId'],
          referenceTable: 'incident_room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'responder_room_name_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'displayName',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'timeline_event',
      dartName: 'TimelineEvent',
      schema: 'public',
      module: 'pulseboard',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'eventType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:TimelineEventType',
        ),
        _isp.ColumnDefinition(
          name: 'actorName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'summary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'previousValue',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'newValue',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'timeline_event_fk_0',
          columns: ['roomId'],
          referenceTable: 'incident_room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'timeline_event_room_time_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ijslc0sa.ActionTask) {
      return _ijslc0sa.ActionTask.fromJson(data) as T;
    }
    if (t == _ivyypu1m.ClaimTaskResult) {
      return _ivyypu1m.ClaimTaskResult.fromJson(data) as T;
    }
    if (t == _i3293i8z.IncidentException) {
      return _i3293i8z.IncidentException.fromJson(data) as T;
    }
    if (t == _irhkd29k.IncidentRoom) {
      return _irhkd29k.IncidentRoom.fromJson(data) as T;
    }
    if (t == _i6xvrivn.PlaybookTemplate) {
      return _i6xvrivn.PlaybookTemplate.fromJson(data) as T;
    }
    if (t == _i5cfxyyf.PostMortemSummary) {
      return _i5cfxyyf.PostMortemSummary.fromJson(data) as T;
    }
    if (t == _ih5zyg1b.PresenceStatus) {
      return _ih5zyg1b.PresenceStatus.fromJson(data) as T;
    }
    if (t == _icn3dxmm.Responder) {
      return _icn3dxmm.Responder.fromJson(data) as T;
    }
    if (t == _iexl5jed.RoomEvent) {
      return _iexl5jed.RoomEvent.fromJson(data) as T;
    }
    if (t == _iibjshgq.RoomEventType) {
      return _iibjshgq.RoomEventType.fromJson(data) as T;
    }
    if (t == _ibiw16uw.RoomSnapshot) {
      return _ibiw16uw.RoomSnapshot.fromJson(data) as T;
    }
    if (t == _itzozd2h.RoomStatus) {
      return _itzozd2h.RoomStatus.fromJson(data) as T;
    }
    if (t == _if75t1d3.SeverityLevel) {
      return _if75t1d3.SeverityLevel.fromJson(data) as T;
    }
    if (t == _ikb9llii.TaskStatus) {
      return _ikb9llii.TaskStatus.fromJson(data) as T;
    }
    if (t == _ixa5vqt3.TimelineEvent) {
      return _ixa5vqt3.TimelineEvent.fromJson(data) as T;
    }
    if (t == _i4hak2d8.TimelineEventType) {
      return _i4hak2d8.TimelineEventType.fromJson(data) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijslc0sa.ActionTask?>()) {
      return (data != null ? _ijslc0sa.ActionTask.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ivyypu1m.ClaimTaskResult?>()) {
      return (data != null ? _ivyypu1m.ClaimTaskResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i3293i8z.IncidentException?>()) {
      return (data != null ? _i3293i8z.IncidentException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_irhkd29k.IncidentRoom?>()) {
      return (data != null ? _irhkd29k.IncidentRoom.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i6xvrivn.PlaybookTemplate?>()) {
      return (data != null ? _i6xvrivn.PlaybookTemplate.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i5cfxyyf.PostMortemSummary?>()) {
      return (data != null ? _i5cfxyyf.PostMortemSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ih5zyg1b.PresenceStatus?>()) {
      return (data != null ? _ih5zyg1b.PresenceStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_icn3dxmm.Responder?>()) {
      return (data != null ? _icn3dxmm.Responder.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iexl5jed.RoomEvent?>()) {
      return (data != null ? _iexl5jed.RoomEvent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iibjshgq.RoomEventType?>()) {
      return (data != null ? _iibjshgq.RoomEventType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ibiw16uw.RoomSnapshot?>()) {
      return (data != null ? _ibiw16uw.RoomSnapshot.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_itzozd2h.RoomStatus?>()) {
      return (data != null ? _itzozd2h.RoomStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_if75t1d3.SeverityLevel?>()) {
      return (data != null ? _if75t1d3.SeverityLevel.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ikb9llii.TaskStatus?>()) {
      return (data != null ? _ikb9llii.TaskStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ixa5vqt3.TimelineEvent?>()) {
      return (data != null ? _ixa5vqt3.TimelineEvent.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i4hak2d8.TimelineEventType?>()) {
      return (data != null ? _i4hak2d8.TimelineEventType.fromJson(data) : null)
          as T;
    }
    if (t == List<_icn3dxmm.Responder>) {
      return (data as List)
              .map((e) => deserialize<_icn3dxmm.Responder>(e))
              .toList()
          as T;
    }
    if (t == List<_ixa5vqt3.TimelineEvent>) {
      return (data as List)
              .map((e) => deserialize<_ixa5vqt3.TimelineEvent>(e))
              .toList()
          as T;
    }
    if (t == List<_ijslc0sa.ActionTask>) {
      return (data as List)
              .map((e) => deserialize<_ijslc0sa.ActionTask>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _izw8z7ou.Greeting => 'Greeting',
      _ijslc0sa.ActionTask => 'ActionTask',
      _ivyypu1m.ClaimTaskResult => 'ClaimTaskResult',
      _i3293i8z.IncidentException => 'IncidentException',
      _irhkd29k.IncidentRoom => 'IncidentRoom',
      _i6xvrivn.PlaybookTemplate => 'PlaybookTemplate',
      _i5cfxyyf.PostMortemSummary => 'PostMortemSummary',
      _ih5zyg1b.PresenceStatus => 'PresenceStatus',
      _icn3dxmm.Responder => 'Responder',
      _iexl5jed.RoomEvent => 'RoomEvent',
      _iibjshgq.RoomEventType => 'RoomEventType',
      _ibiw16uw.RoomSnapshot => 'RoomSnapshot',
      _itzozd2h.RoomStatus => 'RoomStatus',
      _if75t1d3.SeverityLevel => 'SeverityLevel',
      _ikb9llii.TaskStatus => 'TaskStatus',
      _ixa5vqt3.TimelineEvent => 'TimelineEvent',
      _i4hak2d8.TimelineEventType => 'TimelineEventType',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('pulseboard.', '');
    }

    switch (data) {
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ijslc0sa.ActionTask():
        return 'ActionTask';
      case _ivyypu1m.ClaimTaskResult():
        return 'ClaimTaskResult';
      case _i3293i8z.IncidentException():
        return 'IncidentException';
      case _irhkd29k.IncidentRoom():
        return 'IncidentRoom';
      case _i6xvrivn.PlaybookTemplate():
        return 'PlaybookTemplate';
      case _i5cfxyyf.PostMortemSummary():
        return 'PostMortemSummary';
      case _ih5zyg1b.PresenceStatus():
        return 'PresenceStatus';
      case _icn3dxmm.Responder():
        return 'Responder';
      case _iexl5jed.RoomEvent():
        return 'RoomEvent';
      case _iibjshgq.RoomEventType():
        return 'RoomEventType';
      case _ibiw16uw.RoomSnapshot():
        return 'RoomSnapshot';
      case _itzozd2h.RoomStatus():
        return 'RoomStatus';
      case _if75t1d3.SeverityLevel():
        return 'SeverityLevel';
      case _ikb9llii.TaskStatus():
        return 'TaskStatus';
      case _ixa5vqt3.TimelineEvent():
        return 'TimelineEvent';
      case _i4hak2d8.TimelineEventType():
        return 'TimelineEventType';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'ActionTask') {
      return deserialize<_ijslc0sa.ActionTask>(data['data']);
    }
    if (dataClassName == 'ClaimTaskResult') {
      return deserialize<_ivyypu1m.ClaimTaskResult>(data['data']);
    }
    if (dataClassName == 'IncidentException') {
      return deserialize<_i3293i8z.IncidentException>(data['data']);
    }
    if (dataClassName == 'IncidentRoom') {
      return deserialize<_irhkd29k.IncidentRoom>(data['data']);
    }
    if (dataClassName == 'PlaybookTemplate') {
      return deserialize<_i6xvrivn.PlaybookTemplate>(data['data']);
    }
    if (dataClassName == 'PostMortemSummary') {
      return deserialize<_i5cfxyyf.PostMortemSummary>(data['data']);
    }
    if (dataClassName == 'PresenceStatus') {
      return deserialize<_ih5zyg1b.PresenceStatus>(data['data']);
    }
    if (dataClassName == 'Responder') {
      return deserialize<_icn3dxmm.Responder>(data['data']);
    }
    if (dataClassName == 'RoomEvent') {
      return deserialize<_iexl5jed.RoomEvent>(data['data']);
    }
    if (dataClassName == 'RoomEventType') {
      return deserialize<_iibjshgq.RoomEventType>(data['data']);
    }
    if (dataClassName == 'RoomSnapshot') {
      return deserialize<_ibiw16uw.RoomSnapshot>(data['data']);
    }
    if (dataClassName == 'RoomStatus') {
      return deserialize<_itzozd2h.RoomStatus>(data['data']);
    }
    if (dataClassName == 'SeverityLevel') {
      return deserialize<_if75t1d3.SeverityLevel>(data['data']);
    }
    if (dataClassName == 'TaskStatus') {
      return deserialize<_ikb9llii.TaskStatus>(data['data']);
    }
    if (dataClassName == 'TimelineEvent') {
      return deserialize<_ixa5vqt3.TimelineEvent>(data['data']);
    }
    if (dataClassName == 'TimelineEventType') {
      return deserialize<_i4hak2d8.TimelineEventType>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('pulseboard', this);
    _iacs.Protocol().registerHostProtocol('pulseboard', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ijslc0sa.ActionTask:
        return _ijslc0sa.ActionTask.t;
      case _irhkd29k.IncidentRoom:
        return _irhkd29k.IncidentRoom.t;
      case _icn3dxmm.Responder:
        return _icn3dxmm.Responder.t;
      case _ixa5vqt3.TimelineEvent:
        return _ixa5vqt3.TimelineEvent.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'pulseboard';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
