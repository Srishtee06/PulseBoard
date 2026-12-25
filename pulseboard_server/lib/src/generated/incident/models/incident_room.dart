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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;
import '../../incident/models/room_status.dart' as _iu2o42t1;
import '../../incident/models/severity_level.dart' as _inr3lspu;

/// A live or resolved incident war-room.
abstract class IncidentRoom
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      createdByName: jsonSerialization['createdByName'] as String,
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['resolvedAt']),
      resolvedByName: jsonSerialization['resolvedByName'] as String?,
    );
  }

  static final t = IncidentRoomTable();

  static const db = IncidentRoomRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [IncidentRoom]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  IncidentRoom copyWith({
    int? id,
    String? code,
    String? title,
    _inr3lspu.SeverityLevel? severity,
    _inr3lspu.SeverityLevel? peakSeverity,
    _iu2o42t1.RoomStatus? status,
    DateTime? createdAt,
    String? createdByName,
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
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

  static IncidentRoomInclude include() {
    return IncidentRoomInclude._();
  }

  static IncidentRoomIncludeList includeList({
    _is.WhereExpressionBuilder<IncidentRoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IncidentRoomTable>? orderBy,
    _is.OrderByListBuilder<IncidentRoomTable>? orderByList,
    IncidentRoomInclude? include,
  }) {
    return IncidentRoomIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(IncidentRoom.t),
      orderByList: orderByList?.call(IncidentRoom.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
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
      resolvedAt: resolvedAt is _is.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
      resolvedByName: resolvedByName is String?
          ? resolvedByName
          : this.resolvedByName,
    );
  }
}

class IncidentRoomUpdateTable extends _is.UpdateTable<IncidentRoomTable> {
  IncidentRoomUpdateTable(super.table);

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<_inr3lspu.SeverityLevel, _inr3lspu.SeverityLevel> severity(
    _inr3lspu.SeverityLevel value,
  ) => _is.ColumnValue(
    table.severity,
    value,
  );

  _is.ColumnValue<_inr3lspu.SeverityLevel, _inr3lspu.SeverityLevel>
  peakSeverity(_inr3lspu.SeverityLevel value) => _is.ColumnValue(
    table.peakSeverity,
    value,
  );

  _is.ColumnValue<_iu2o42t1.RoomStatus, _iu2o42t1.RoomStatus> status(
    _iu2o42t1.RoomStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<String, String> createdByName(String value) =>
      _is.ColumnValue(
        table.createdByName,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> resolvedAt(DateTime? value) =>
      _is.ColumnValue(
        table.resolvedAt,
        value,
      );

  _is.ColumnValue<String, String> resolvedByName(String? value) =>
      _is.ColumnValue(
        table.resolvedByName,
        value,
      );
}

class IncidentRoomTable extends _is.Table<int?> {
  IncidentRoomTable({super.tableRelation}) : super(tableName: 'incident_room') {
    updateTable = IncidentRoomUpdateTable(this);
    code = _is.ColumnString(
      'code',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
      hasDefault: true,
    );
    severity = _is.ColumnEnum(
      'severity',
      this,
      _is.EnumSerialization.byName,
    );
    peakSeverity = _is.ColumnEnum(
      'peakSeverity',
      this,
      _is.EnumSerialization.byName,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    createdByName = _is.ColumnString(
      'createdByName',
      this,
    );
    resolvedAt = _is.ColumnDateTime(
      'resolvedAt',
      this,
    );
    resolvedByName = _is.ColumnString(
      'resolvedByName',
      this,
    );
  }

  late final IncidentRoomUpdateTable updateTable;

  /// Unique 4-digit room code prefixed with INC- (e.g., INC-4021).
  late final _is.ColumnString code;

  /// Concise title describing the incident.
  late final _is.ColumnString title;

  /// Current active severity level.
  late final _is.ColumnEnum<_inr3lspu.SeverityLevel> severity;

  /// Highest severity reached during the incident lifecycle.
  late final _is.ColumnEnum<_inr3lspu.SeverityLevel> peakSeverity;

  /// Current lifecycle status (active or resolved).
  late final _is.ColumnEnum<_iu2o42t1.RoomStatus> status;

  /// When the incident room was created (UTC).
  late final _is.ColumnDateTime createdAt;

  /// Display name of the responder who started the room.
  late final _is.ColumnString createdByName;

  /// When the incident was marked All Clear (UTC).
  late final _is.ColumnDateTime resolvedAt;

  /// Display name of the responder who triggered All Clear.
  late final _is.ColumnString resolvedByName;

  @override
  List<_is.Column> get columns => [
    id,
    code,
    title,
    severity,
    peakSeverity,
    status,
    createdAt,
    createdByName,
    resolvedAt,
    resolvedByName,
  ];
}

class IncidentRoomInclude extends _is.IncludeObject {
  IncidentRoomInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => IncidentRoom.t;
}

class IncidentRoomIncludeList extends _is.IncludeList {
  IncidentRoomIncludeList._({
    _is.WhereExpressionBuilder<IncidentRoomTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(IncidentRoom.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => IncidentRoom.t;
}

class IncidentRoomRepository {
  const IncidentRoomRepository._();

  /// Returns a list of [IncidentRoom]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<IncidentRoom>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IncidentRoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IncidentRoomTable>? orderBy,
    _is.OrderByListBuilder<IncidentRoomTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<IncidentRoom>(
      where: where?.call(IncidentRoom.t),
      orderBy: orderBy?.call(IncidentRoom.t),
      orderByList: orderByList?.call(IncidentRoom.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [IncidentRoom]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `IncidentRoom.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<IncidentRoom>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IncidentRoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IncidentRoomTable>? orderBy,
    _is.OrderByListBuilder<IncidentRoomTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<IncidentRoom>(
      where: where?.call(IncidentRoom.t),
      orderBy: orderBy?.call(IncidentRoom.t),
      orderByList: orderByList?.call(IncidentRoom.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [IncidentRoom] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<IncidentRoom?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IncidentRoomTable>? where,
    int? offset,
    _is.OrderByBuilder<IncidentRoomTable>? orderBy,
    _is.OrderByListBuilder<IncidentRoomTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<IncidentRoom>(
      where: where?.call(IncidentRoom.t),
      orderBy: orderBy?.call(IncidentRoom.t),
      orderByList: orderByList?.call(IncidentRoom.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [IncidentRoom] by its [id] or null if no such row exists.
  Future<IncidentRoom?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<IncidentRoom>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [IncidentRoom]s in the list and returns the inserted rows.
  ///
  /// The returned [IncidentRoom]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<IncidentRoom>> insert(
    _is.DatabaseSession session,
    List<IncidentRoom> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<IncidentRoom>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [IncidentRoom] and returns the inserted row.
  ///
  /// The returned [IncidentRoom] will have its `id` field set.
  Future<IncidentRoom> insertRow(
    _is.DatabaseSession session,
    IncidentRoom row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<IncidentRoom>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [IncidentRoom]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [IncidentRoom]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<IncidentRoom>> upsert(
    _is.DatabaseSession session,
    List<IncidentRoom> rows, {
    required _is.ColumnSelections<IncidentRoomTable> conflictColumns,
    _is.ColumnSelections<IncidentRoomTable>? updateColumns,
    _is.WhereExpressionBuilder<IncidentRoomTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<IncidentRoom>(
      rows,
      conflictColumns: conflictColumns(IncidentRoom.t),
      updateColumns: updateColumns?.call(IncidentRoom.t),
      updateWhere: updateWhere?.call(IncidentRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [IncidentRoom] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [IncidentRoom] will have its `id` field set.
  Future<IncidentRoom?> upsertRow(
    _is.DatabaseSession session,
    IncidentRoom row, {
    required _is.ColumnSelections<IncidentRoomTable> conflictColumns,
    _is.ColumnSelections<IncidentRoomTable>? updateColumns,
    _is.WhereExpressionBuilder<IncidentRoomTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<IncidentRoom>(
      row,
      conflictColumns: conflictColumns(IncidentRoom.t),
      updateColumns: updateColumns?.call(IncidentRoom.t),
      updateWhere: updateWhere?.call(IncidentRoom.t),
      transaction: transaction,
    );
  }

  /// Updates all [IncidentRoom]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<IncidentRoom>> update(
    _is.DatabaseSession session,
    List<IncidentRoom> rows, {
    _is.ColumnSelections<IncidentRoomTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<IncidentRoom>(
      rows,
      columns: columns?.call(IncidentRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [IncidentRoom]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<IncidentRoom> updateRow(
    _is.DatabaseSession session,
    IncidentRoom row, {
    _is.ColumnSelections<IncidentRoomTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<IncidentRoom>(
      row,
      columns: columns?.call(IncidentRoom.t),
      transaction: transaction,
    );
  }

  /// Updates a single [IncidentRoom] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<IncidentRoom?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<IncidentRoomUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<IncidentRoom>(
      id,
      columnValues: columnValues(IncidentRoom.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [IncidentRoom]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<IncidentRoom>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<IncidentRoomUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<IncidentRoomTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IncidentRoomTable>? orderBy,
    _is.OrderByListBuilder<IncidentRoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<IncidentRoom>(
      columnValues: columnValues(IncidentRoom.t.updateTable),
      where: where(IncidentRoom.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(IncidentRoom.t),
      orderByList: orderByList?.call(IncidentRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [IncidentRoom]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<IncidentRoom>> delete(
    _is.DatabaseSession session,
    List<IncidentRoom> rows, {
    _is.OrderByBuilder<IncidentRoomTable>? orderBy,
    _is.OrderByListBuilder<IncidentRoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<IncidentRoom>(
      rows,
      orderBy: orderBy?.call(IncidentRoom.t),
      orderByList: orderByList?.call(IncidentRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [IncidentRoom].
  Future<IncidentRoom> deleteRow(
    _is.DatabaseSession session,
    IncidentRoom row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<IncidentRoom>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<IncidentRoom>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<IncidentRoomTable> where,
    _is.OrderByBuilder<IncidentRoomTable>? orderBy,
    _is.OrderByListBuilder<IncidentRoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<IncidentRoom>(
      where: where(IncidentRoom.t),
      orderBy: orderBy?.call(IncidentRoom.t),
      orderByList: orderByList?.call(IncidentRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IncidentRoomTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<IncidentRoom>(
      where: where?.call(IncidentRoom.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [IncidentRoom] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<IncidentRoomTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<IncidentRoom>(
      where: where(IncidentRoom.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
