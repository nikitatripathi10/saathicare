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

/// A chronological care-log message attached to a booking (live updates & notes).
abstract class VisitUpdate
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  VisitUpdate._({
    this.id,
    required this.bookingId,
    required this.senderRole,
    required this.senderName,
    required this.message,
    required this.createdAt,
  });

  factory VisitUpdate({
    int? id,
    required int bookingId,
    required String senderRole,
    required String senderName,
    required String message,
    required DateTime createdAt,
  }) = _VisitUpdateImpl;

  factory VisitUpdate.fromJson(Map<String, dynamic> jsonSerialization) {
    return VisitUpdate(
      id: jsonSerialization['id'] as int?,
      bookingId: jsonSerialization['bookingId'] as int,
      senderRole: jsonSerialization['senderRole'] as String,
      senderName: jsonSerialization['senderName'] as String,
      message: jsonSerialization['message'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = VisitUpdateTable();

  static const db = VisitUpdateRepository._();

  @override
  int? id;

  int bookingId;

  String senderRole;

  String senderName;

  String message;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [VisitUpdate]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  VisitUpdate copyWith({
    int? id,
    int? bookingId,
    String? senderRole,
    String? senderName,
    String? message,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VisitUpdate',
      if (id != null) 'id': id,
      'bookingId': bookingId,
      'senderRole': senderRole,
      'senderName': senderName,
      'message': message,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VisitUpdate',
      if (id != null) 'id': id,
      'bookingId': bookingId,
      'senderRole': senderRole,
      'senderName': senderName,
      'message': message,
      'createdAt': createdAt.toJson(),
    };
  }

  static VisitUpdateInclude include() {
    return VisitUpdateInclude._();
  }

  static VisitUpdateIncludeList includeList({
    _is.WhereExpressionBuilder<VisitUpdateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VisitUpdateTable>? orderBy,
    _is.OrderByListBuilder<VisitUpdateTable>? orderByList,
    VisitUpdateInclude? include,
  }) {
    return VisitUpdateIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VisitUpdate.t),
      orderByList: orderByList?.call(VisitUpdate.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VisitUpdateImpl extends VisitUpdate {
  _VisitUpdateImpl({
    int? id,
    required int bookingId,
    required String senderRole,
    required String senderName,
    required String message,
    required DateTime createdAt,
  }) : super._(
         id: id,
         bookingId: bookingId,
         senderRole: senderRole,
         senderName: senderName,
         message: message,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [VisitUpdate]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  VisitUpdate copyWith({
    Object? id = _Undefined,
    int? bookingId,
    String? senderRole,
    String? senderName,
    String? message,
    DateTime? createdAt,
  }) {
    return VisitUpdate(
      id: id is int? ? id : this.id,
      bookingId: bookingId ?? this.bookingId,
      senderRole: senderRole ?? this.senderRole,
      senderName: senderName ?? this.senderName,
      message: message ?? this.message,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class VisitUpdateUpdateTable extends _is.UpdateTable<VisitUpdateTable> {
  VisitUpdateUpdateTable(super.table);

  _is.ColumnValue<int, int> bookingId(int value) => _is.ColumnValue(
    table.bookingId,
    value,
  );

  _is.ColumnValue<String, String> senderRole(String value) => _is.ColumnValue(
    table.senderRole,
    value,
  );

  _is.ColumnValue<String, String> senderName(String value) => _is.ColumnValue(
    table.senderName,
    value,
  );

  _is.ColumnValue<String, String> message(String value) => _is.ColumnValue(
    table.message,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class VisitUpdateTable extends _is.Table<int?> {
  VisitUpdateTable({super.tableRelation}) : super(tableName: 'visit_update') {
    updateTable = VisitUpdateUpdateTable(this);
    bookingId = _is.ColumnInt(
      'bookingId',
      this,
    );
    senderRole = _is.ColumnString(
      'senderRole',
      this,
    );
    senderName = _is.ColumnString(
      'senderName',
      this,
    );
    message = _is.ColumnString(
      'message',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final VisitUpdateUpdateTable updateTable;

  late final _is.ColumnInt bookingId;

  late final _is.ColumnString senderRole;

  late final _is.ColumnString senderName;

  late final _is.ColumnString message;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    bookingId,
    senderRole,
    senderName,
    message,
    createdAt,
  ];
}

class VisitUpdateInclude extends _is.IncludeObject {
  VisitUpdateInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => VisitUpdate.t;
}

class VisitUpdateIncludeList extends _is.IncludeList {
  VisitUpdateIncludeList._({
    _is.WhereExpressionBuilder<VisitUpdateTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(VisitUpdate.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => VisitUpdate.t;
}

class VisitUpdateRepository {
  const VisitUpdateRepository._();

  /// Returns a list of [VisitUpdate]s matching the given query parameters.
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
  Future<List<VisitUpdate>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VisitUpdateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VisitUpdateTable>? orderBy,
    _is.OrderByListBuilder<VisitUpdateTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<VisitUpdate>(
      where: where?.call(VisitUpdate.t),
      orderBy: orderBy?.call(VisitUpdate.t),
      orderByList: orderByList?.call(VisitUpdate.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [VisitUpdate]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `VisitUpdate.t`.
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
  _ida.Stream<List<VisitUpdate>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VisitUpdateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VisitUpdateTable>? orderBy,
    _is.OrderByListBuilder<VisitUpdateTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<VisitUpdate>(
      where: where?.call(VisitUpdate.t),
      orderBy: orderBy?.call(VisitUpdate.t),
      orderByList: orderByList?.call(VisitUpdate.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [VisitUpdate] matching the given query parameters.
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
  Future<VisitUpdate?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VisitUpdateTable>? where,
    int? offset,
    _is.OrderByBuilder<VisitUpdateTable>? orderBy,
    _is.OrderByListBuilder<VisitUpdateTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<VisitUpdate>(
      where: where?.call(VisitUpdate.t),
      orderBy: orderBy?.call(VisitUpdate.t),
      orderByList: orderByList?.call(VisitUpdate.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [VisitUpdate] by its [id] or null if no such row exists.
  Future<VisitUpdate?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<VisitUpdate>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [VisitUpdate]s in the list and returns the inserted rows.
  ///
  /// The returned [VisitUpdate]s will have their `id` fields set.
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
  Future<List<VisitUpdate>> insert(
    _is.DatabaseSession session,
    List<VisitUpdate> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<VisitUpdate>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [VisitUpdate] and returns the inserted row.
  ///
  /// The returned [VisitUpdate] will have its `id` field set.
  Future<VisitUpdate> insertRow(
    _is.DatabaseSession session,
    VisitUpdate row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<VisitUpdate>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [VisitUpdate]s in the list and returns the resulting rows.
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
  /// The returned [VisitUpdate]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VisitUpdate>> upsert(
    _is.DatabaseSession session,
    List<VisitUpdate> rows, {
    required _is.ColumnSelections<VisitUpdateTable> conflictColumns,
    _is.ColumnSelections<VisitUpdateTable>? updateColumns,
    _is.WhereExpressionBuilder<VisitUpdateTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<VisitUpdate>(
      rows,
      conflictColumns: conflictColumns(VisitUpdate.t),
      updateColumns: updateColumns?.call(VisitUpdate.t),
      updateWhere: updateWhere?.call(VisitUpdate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [VisitUpdate] and returns the resulting row.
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
  /// The returned [VisitUpdate] will have its `id` field set.
  Future<VisitUpdate?> upsertRow(
    _is.DatabaseSession session,
    VisitUpdate row, {
    required _is.ColumnSelections<VisitUpdateTable> conflictColumns,
    _is.ColumnSelections<VisitUpdateTable>? updateColumns,
    _is.WhereExpressionBuilder<VisitUpdateTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<VisitUpdate>(
      row,
      conflictColumns: conflictColumns(VisitUpdate.t),
      updateColumns: updateColumns?.call(VisitUpdate.t),
      updateWhere: updateWhere?.call(VisitUpdate.t),
      transaction: transaction,
    );
  }

  /// Updates all [VisitUpdate]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VisitUpdate>> update(
    _is.DatabaseSession session,
    List<VisitUpdate> rows, {
    _is.ColumnSelections<VisitUpdateTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<VisitUpdate>(
      rows,
      columns: columns?.call(VisitUpdate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [VisitUpdate]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<VisitUpdate> updateRow(
    _is.DatabaseSession session,
    VisitUpdate row, {
    _is.ColumnSelections<VisitUpdateTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<VisitUpdate>(
      row,
      columns: columns?.call(VisitUpdate.t),
      transaction: transaction,
    );
  }

  /// Updates a single [VisitUpdate] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<VisitUpdate?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<VisitUpdateUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<VisitUpdate>(
      id,
      columnValues: columnValues(VisitUpdate.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [VisitUpdate]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VisitUpdate>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<VisitUpdateUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<VisitUpdateTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VisitUpdateTable>? orderBy,
    _is.OrderByListBuilder<VisitUpdateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<VisitUpdate>(
      columnValues: columnValues(VisitUpdate.t.updateTable),
      where: where(VisitUpdate.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VisitUpdate.t),
      orderByList: orderByList?.call(VisitUpdate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [VisitUpdate]s in the list and returns the deleted rows.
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
  Future<List<VisitUpdate>> delete(
    _is.DatabaseSession session,
    List<VisitUpdate> rows, {
    _is.OrderByBuilder<VisitUpdateTable>? orderBy,
    _is.OrderByListBuilder<VisitUpdateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<VisitUpdate>(
      rows,
      orderBy: orderBy?.call(VisitUpdate.t),
      orderByList: orderByList?.call(VisitUpdate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [VisitUpdate].
  Future<VisitUpdate> deleteRow(
    _is.DatabaseSession session,
    VisitUpdate row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<VisitUpdate>(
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
  Future<List<VisitUpdate>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VisitUpdateTable> where,
    _is.OrderByBuilder<VisitUpdateTable>? orderBy,
    _is.OrderByListBuilder<VisitUpdateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<VisitUpdate>(
      where: where(VisitUpdate.t),
      orderBy: orderBy?.call(VisitUpdate.t),
      orderByList: orderByList?.call(VisitUpdate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VisitUpdateTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<VisitUpdate>(
      where: where?.call(VisitUpdate.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [VisitUpdate] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VisitUpdateTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<VisitUpdate>(
      where: where(VisitUpdate.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
