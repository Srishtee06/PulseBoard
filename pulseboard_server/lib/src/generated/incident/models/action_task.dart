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
import '../../incident/models/task_status.dart' as _ilqw68yw;

/// A claimable action item in the war-room queue with mutex ownership.
abstract class ActionTask
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['claimedAt']),
      backupRequested: jsonSerialization['backupRequested'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['backupRequested'],
            ),
      backupRequestedAt: jsonSerialization['backupRequestedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['backupRequestedAt'],
            ),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ActionTaskTable();

  static const db = ActionTaskRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ActionTask]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ActionTask copyWith({
    int? id,
    int? roomId,
    String? title,
    _ilqw68yw.TaskStatus? status,
    int? claimedById,
    String? claimedByName,
    DateTime? claimedAt = const _is.$UndefinedDateTime(),
    bool? backupRequested,
    DateTime? backupRequestedAt = const _is.$UndefinedDateTime(),
    DateTime? completedAt = const _is.$UndefinedDateTime(),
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

  static ActionTaskInclude include() {
    return ActionTaskInclude._();
  }

  static ActionTaskIncludeList includeList({
    _is.WhereExpressionBuilder<ActionTaskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ActionTaskTable>? orderBy,
    _is.OrderByListBuilder<ActionTaskTable>? orderByList,
    ActionTaskInclude? include,
  }) {
    return ActionTaskIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ActionTask.t),
      orderByList: orderByList?.call(ActionTask.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
  @override
  ActionTask copyWith({
    Object? id = _Undefined,
    int? roomId,
    String? title,
    _ilqw68yw.TaskStatus? status,
    Object? claimedById = _Undefined,
    Object? claimedByName = _Undefined,
    DateTime? claimedAt = const _is.$UndefinedDateTime(),
    bool? backupRequested,
    DateTime? backupRequestedAt = const _is.$UndefinedDateTime(),
    DateTime? completedAt = const _is.$UndefinedDateTime(),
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
      claimedAt: claimedAt is _is.UndefinedSentinel
          ? this.claimedAt
          : claimedAt,
      backupRequested: backupRequested ?? this.backupRequested,
      backupRequestedAt: backupRequestedAt is _is.UndefinedSentinel
          ? this.backupRequestedAt
          : backupRequestedAt,
      completedAt: completedAt is _is.UndefinedSentinel
          ? this.completedAt
          : completedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ActionTaskUpdateTable extends _is.UpdateTable<ActionTaskTable> {
  ActionTaskUpdateTable(super.table);

  _is.ColumnValue<int, int> roomId(int value) => _is.ColumnValue(
    table.roomId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<_ilqw68yw.TaskStatus, _ilqw68yw.TaskStatus> status(
    _ilqw68yw.TaskStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> claimedById(int? value) => _is.ColumnValue(
    table.claimedById,
    value,
  );

  _is.ColumnValue<String, String> claimedByName(String? value) =>
      _is.ColumnValue(
        table.claimedByName,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> claimedAt(DateTime? value) =>
      _is.ColumnValue(
        table.claimedAt,
        value,
      );

  _is.ColumnValue<bool, bool> backupRequested(bool value) => _is.ColumnValue(
    table.backupRequested,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> backupRequestedAt(DateTime? value) =>
      _is.ColumnValue(
        table.backupRequestedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> completedAt(DateTime? value) =>
      _is.ColumnValue(
        table.completedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ActionTaskTable extends _is.Table<int?> {
  ActionTaskTable({super.tableRelation}) : super(tableName: 'action_task') {
    updateTable = ActionTaskUpdateTable(this);
    roomId = _is.ColumnInt(
      'roomId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    claimedById = _is.ColumnInt(
      'claimedById',
      this,
    );
    claimedByName = _is.ColumnString(
      'claimedByName',
      this,
    );
    claimedAt = _is.ColumnDateTime(
      'claimedAt',
      this,
    );
    backupRequested = _is.ColumnBool(
      'backupRequested',
      this,
      hasDefault: true,
    );
    backupRequestedAt = _is.ColumnDateTime(
      'backupRequestedAt',
      this,
    );
    completedAt = _is.ColumnDateTime(
      'completedAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final ActionTaskUpdateTable updateTable;

  /// Foreign key referencing the incident room.
  late final _is.ColumnInt roomId;

  /// Actionable task description.
  late final _is.ColumnString title;

  /// Execution status (open, claimed, or completed).
  late final _is.ColumnEnum<_ilqw68yw.TaskStatus> status;

  /// Nullable foreign key to the responder currently holding the lock.
  late final _is.ColumnInt claimedById;

  /// Denormalized holder name for fast rendering and post-mortem snapshots.
  late final _is.ColumnString claimedByName;

  /// Timestamp when the task lock was acquired (UTC).
  late final _is.ColumnDateTime claimedAt;

  /// True when the current holder requested backup / handoff on this task.
  late final _is.ColumnBool backupRequested;

  /// Timestamp when backup was requested (UTC).
  late final _is.ColumnDateTime backupRequestedAt;

  /// Timestamp when the task was marked completed (UTC).
  late final _is.ColumnDateTime completedAt;

  /// Timestamp when the task was created (UTC).
  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    title,
    status,
    claimedById,
    claimedByName,
    claimedAt,
    backupRequested,
    backupRequestedAt,
    completedAt,
    createdAt,
  ];
}

class ActionTaskInclude extends _is.IncludeObject {
  ActionTaskInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ActionTask.t;
}

class ActionTaskIncludeList extends _is.IncludeList {
  ActionTaskIncludeList._({
    _is.WhereExpressionBuilder<ActionTaskTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ActionTask.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ActionTask.t;
}

class ActionTaskRepository {
  const ActionTaskRepository._();

  /// Returns a list of [ActionTask]s matching the given query parameters.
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
  Future<List<ActionTask>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ActionTaskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ActionTaskTable>? orderBy,
    _is.OrderByListBuilder<ActionTaskTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ActionTask>(
      where: where?.call(ActionTask.t),
      orderBy: orderBy?.call(ActionTask.t),
      orderByList: orderByList?.call(ActionTask.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ActionTask]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ActionTask.t`.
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
  _ida.Stream<List<ActionTask>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ActionTaskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ActionTaskTable>? orderBy,
    _is.OrderByListBuilder<ActionTaskTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ActionTask>(
      where: where?.call(ActionTask.t),
      orderBy: orderBy?.call(ActionTask.t),
      orderByList: orderByList?.call(ActionTask.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ActionTask] matching the given query parameters.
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
  Future<ActionTask?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ActionTaskTable>? where,
    int? offset,
    _is.OrderByBuilder<ActionTaskTable>? orderBy,
    _is.OrderByListBuilder<ActionTaskTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ActionTask>(
      where: where?.call(ActionTask.t),
      orderBy: orderBy?.call(ActionTask.t),
      orderByList: orderByList?.call(ActionTask.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ActionTask] by its [id] or null if no such row exists.
  Future<ActionTask?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ActionTask>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ActionTask]s in the list and returns the inserted rows.
  ///
  /// The returned [ActionTask]s will have their `id` fields set.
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
  Future<List<ActionTask>> insert(
    _is.DatabaseSession session,
    List<ActionTask> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ActionTask>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ActionTask] and returns the inserted row.
  ///
  /// The returned [ActionTask] will have its `id` field set.
  Future<ActionTask> insertRow(
    _is.DatabaseSession session,
    ActionTask row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ActionTask>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ActionTask]s in the list and returns the resulting rows.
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
  /// The returned [ActionTask]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ActionTask>> upsert(
    _is.DatabaseSession session,
    List<ActionTask> rows, {
    required _is.ColumnSelections<ActionTaskTable> conflictColumns,
    _is.ColumnSelections<ActionTaskTable>? updateColumns,
    _is.WhereExpressionBuilder<ActionTaskTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ActionTask>(
      rows,
      conflictColumns: conflictColumns(ActionTask.t),
      updateColumns: updateColumns?.call(ActionTask.t),
      updateWhere: updateWhere?.call(ActionTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ActionTask] and returns the resulting row.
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
  /// The returned [ActionTask] will have its `id` field set.
  Future<ActionTask?> upsertRow(
    _is.DatabaseSession session,
    ActionTask row, {
    required _is.ColumnSelections<ActionTaskTable> conflictColumns,
    _is.ColumnSelections<ActionTaskTable>? updateColumns,
    _is.WhereExpressionBuilder<ActionTaskTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ActionTask>(
      row,
      conflictColumns: conflictColumns(ActionTask.t),
      updateColumns: updateColumns?.call(ActionTask.t),
      updateWhere: updateWhere?.call(ActionTask.t),
      transaction: transaction,
    );
  }

  /// Updates all [ActionTask]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ActionTask>> update(
    _is.DatabaseSession session,
    List<ActionTask> rows, {
    _is.ColumnSelections<ActionTaskTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ActionTask>(
      rows,
      columns: columns?.call(ActionTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ActionTask]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ActionTask> updateRow(
    _is.DatabaseSession session,
    ActionTask row, {
    _is.ColumnSelections<ActionTaskTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ActionTask>(
      row,
      columns: columns?.call(ActionTask.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ActionTask] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ActionTask?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ActionTaskUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ActionTask>(
      id,
      columnValues: columnValues(ActionTask.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ActionTask]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ActionTask>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ActionTaskUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ActionTaskTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ActionTaskTable>? orderBy,
    _is.OrderByListBuilder<ActionTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ActionTask>(
      columnValues: columnValues(ActionTask.t.updateTable),
      where: where(ActionTask.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ActionTask.t),
      orderByList: orderByList?.call(ActionTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ActionTask]s in the list and returns the deleted rows.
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
  Future<List<ActionTask>> delete(
    _is.DatabaseSession session,
    List<ActionTask> rows, {
    _is.OrderByBuilder<ActionTaskTable>? orderBy,
    _is.OrderByListBuilder<ActionTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ActionTask>(
      rows,
      orderBy: orderBy?.call(ActionTask.t),
      orderByList: orderByList?.call(ActionTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ActionTask].
  Future<ActionTask> deleteRow(
    _is.DatabaseSession session,
    ActionTask row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ActionTask>(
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
  Future<List<ActionTask>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ActionTaskTable> where,
    _is.OrderByBuilder<ActionTaskTable>? orderBy,
    _is.OrderByListBuilder<ActionTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ActionTask>(
      where: where(ActionTask.t),
      orderBy: orderBy?.call(ActionTask.t),
      orderByList: orderByList?.call(ActionTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ActionTaskTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ActionTask>(
      where: where?.call(ActionTask.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ActionTask] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ActionTaskTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ActionTask>(
      where: where(ActionTask.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
