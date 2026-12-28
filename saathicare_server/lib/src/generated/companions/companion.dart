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
import '../bookings/service_category.dart' as _igbgqk6q;

/// Registered companion profile in the SaathiCare Care Network.
abstract class Companion
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Companion._({
    this.id,
    required this.name,
    required this.city,
    _igbgqk6q.ServiceCategory? specialty,
    required this.languages,
    required this.bio,
    bool? verified,
    bool? active,
    int? completedVisits,
    int? ratingSum,
    int? ratingCount,
    required this.createdAt,
  }) : specialty = specialty ?? _igbgqk6q.ServiceCategory.hospital,
       verified = verified ?? false,
       active = active ?? true,
       completedVisits = completedVisits ?? 0,
       ratingSum = ratingSum ?? 0,
       ratingCount = ratingCount ?? 0;

  factory Companion({
    int? id,
    required String name,
    required String city,
    _igbgqk6q.ServiceCategory? specialty,
    required String languages,
    required String bio,
    bool? verified,
    bool? active,
    int? completedVisits,
    int? ratingSum,
    int? ratingCount,
    required DateTime createdAt,
  }) = _CompanionImpl;

  factory Companion.fromJson(Map<String, dynamic> jsonSerialization) {
    return Companion(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      city: jsonSerialization['city'] as String,
      specialty: jsonSerialization['specialty'] == null
          ? null
          : _igbgqk6q.ServiceCategory.fromJson(
              (jsonSerialization['specialty'] as String),
            ),
      languages: jsonSerialization['languages'] as String,
      bio: jsonSerialization['bio'] as String,
      verified: jsonSerialization['verified'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['verified']),
      active: jsonSerialization['active'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['active']),
      completedVisits: jsonSerialization['completedVisits'] as int?,
      ratingSum: jsonSerialization['ratingSum'] as int?,
      ratingCount: jsonSerialization['ratingCount'] as int?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = CompanionTable();

  static const db = CompanionRepository._();

  @override
  int? id;

  String name;

  String city;

  _igbgqk6q.ServiceCategory specialty;

  String languages;

  String bio;

  bool verified;

  bool active;

  int completedVisits;

  int ratingSum;

  int ratingCount;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Companion]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Companion copyWith({
    int? id,
    String? name,
    String? city,
    _igbgqk6q.ServiceCategory? specialty,
    String? languages,
    String? bio,
    bool? verified,
    bool? active,
    int? completedVisits,
    int? ratingSum,
    int? ratingCount,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Companion',
      if (id != null) 'id': id,
      'name': name,
      'city': city,
      'specialty': specialty.toJson(),
      'languages': languages,
      'bio': bio,
      'verified': verified,
      'active': active,
      'completedVisits': completedVisits,
      'ratingSum': ratingSum,
      'ratingCount': ratingCount,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Companion',
      if (id != null) 'id': id,
      'name': name,
      'city': city,
      'specialty': specialty.toJson(),
      'languages': languages,
      'bio': bio,
      'verified': verified,
      'active': active,
      'completedVisits': completedVisits,
      'ratingSum': ratingSum,
      'ratingCount': ratingCount,
      'createdAt': createdAt.toJson(),
    };
  }

  static CompanionInclude include() {
    return CompanionInclude._();
  }

  static CompanionIncludeList includeList({
    _is.WhereExpressionBuilder<CompanionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CompanionTable>? orderBy,
    _is.OrderByListBuilder<CompanionTable>? orderByList,
    CompanionInclude? include,
  }) {
    return CompanionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Companion.t),
      orderByList: orderByList?.call(Companion.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CompanionImpl extends Companion {
  _CompanionImpl({
    int? id,
    required String name,
    required String city,
    _igbgqk6q.ServiceCategory? specialty,
    required String languages,
    required String bio,
    bool? verified,
    bool? active,
    int? completedVisits,
    int? ratingSum,
    int? ratingCount,
    required DateTime createdAt,
  }) : super._(
         id: id,
         name: name,
         city: city,
         specialty: specialty,
         languages: languages,
         bio: bio,
         verified: verified,
         active: active,
         completedVisits: completedVisits,
         ratingSum: ratingSum,
         ratingCount: ratingCount,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Companion]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Companion copyWith({
    Object? id = _Undefined,
    String? name,
    String? city,
    _igbgqk6q.ServiceCategory? specialty,
    String? languages,
    String? bio,
    bool? verified,
    bool? active,
    int? completedVisits,
    int? ratingSum,
    int? ratingCount,
    DateTime? createdAt,
  }) {
    return Companion(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      city: city ?? this.city,
      specialty: specialty ?? this.specialty,
      languages: languages ?? this.languages,
      bio: bio ?? this.bio,
      verified: verified ?? this.verified,
      active: active ?? this.active,
      completedVisits: completedVisits ?? this.completedVisits,
      ratingSum: ratingSum ?? this.ratingSum,
      ratingCount: ratingCount ?? this.ratingCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CompanionUpdateTable extends _is.UpdateTable<CompanionTable> {
  CompanionUpdateTable(super.table);

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> city(String value) => _is.ColumnValue(
    table.city,
    value,
  );

  _is.ColumnValue<_igbgqk6q.ServiceCategory, _igbgqk6q.ServiceCategory>
  specialty(_igbgqk6q.ServiceCategory value) => _is.ColumnValue(
    table.specialty,
    value,
  );

  _is.ColumnValue<String, String> languages(String value) => _is.ColumnValue(
    table.languages,
    value,
  );

  _is.ColumnValue<String, String> bio(String value) => _is.ColumnValue(
    table.bio,
    value,
  );

  _is.ColumnValue<bool, bool> verified(bool value) => _is.ColumnValue(
    table.verified,
    value,
  );

  _is.ColumnValue<bool, bool> active(bool value) => _is.ColumnValue(
    table.active,
    value,
  );

  _is.ColumnValue<int, int> completedVisits(int value) => _is.ColumnValue(
    table.completedVisits,
    value,
  );

  _is.ColumnValue<int, int> ratingSum(int value) => _is.ColumnValue(
    table.ratingSum,
    value,
  );

  _is.ColumnValue<int, int> ratingCount(int value) => _is.ColumnValue(
    table.ratingCount,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class CompanionTable extends _is.Table<int?> {
  CompanionTable({super.tableRelation}) : super(tableName: 'companion') {
    updateTable = CompanionUpdateTable(this);
    name = _is.ColumnString(
      'name',
      this,
    );
    city = _is.ColumnString(
      'city',
      this,
    );
    specialty = _is.ColumnEnum(
      'specialty',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    languages = _is.ColumnString(
      'languages',
      this,
    );
    bio = _is.ColumnString(
      'bio',
      this,
    );
    verified = _is.ColumnBool(
      'verified',
      this,
      hasDefault: true,
    );
    active = _is.ColumnBool(
      'active',
      this,
      hasDefault: true,
    );
    completedVisits = _is.ColumnInt(
      'completedVisits',
      this,
      hasDefault: true,
    );
    ratingSum = _is.ColumnInt(
      'ratingSum',
      this,
      hasDefault: true,
    );
    ratingCount = _is.ColumnInt(
      'ratingCount',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final CompanionUpdateTable updateTable;

  late final _is.ColumnString name;

  late final _is.ColumnString city;

  late final _is.ColumnEnum<_igbgqk6q.ServiceCategory> specialty;

  late final _is.ColumnString languages;

  late final _is.ColumnString bio;

  late final _is.ColumnBool verified;

  late final _is.ColumnBool active;

  late final _is.ColumnInt completedVisits;

  late final _is.ColumnInt ratingSum;

  late final _is.ColumnInt ratingCount;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    name,
    city,
    specialty,
    languages,
    bio,
    verified,
    active,
    completedVisits,
    ratingSum,
    ratingCount,
    createdAt,
  ];
}

class CompanionInclude extends _is.IncludeObject {
  CompanionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Companion.t;
}

class CompanionIncludeList extends _is.IncludeList {
  CompanionIncludeList._({
    _is.WhereExpressionBuilder<CompanionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Companion.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Companion.t;
}

class CompanionRepository {
  const CompanionRepository._();

  /// Returns a list of [Companion]s matching the given query parameters.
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
  Future<List<Companion>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CompanionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CompanionTable>? orderBy,
    _is.OrderByListBuilder<CompanionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Companion>(
      where: where?.call(Companion.t),
      orderBy: orderBy?.call(Companion.t),
      orderByList: orderByList?.call(Companion.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Companion]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Companion.t`.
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
  _ida.Stream<List<Companion>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CompanionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CompanionTable>? orderBy,
    _is.OrderByListBuilder<CompanionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Companion>(
      where: where?.call(Companion.t),
      orderBy: orderBy?.call(Companion.t),
      orderByList: orderByList?.call(Companion.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Companion] matching the given query parameters.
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
  Future<Companion?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CompanionTable>? where,
    int? offset,
    _is.OrderByBuilder<CompanionTable>? orderBy,
    _is.OrderByListBuilder<CompanionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Companion>(
      where: where?.call(Companion.t),
      orderBy: orderBy?.call(Companion.t),
      orderByList: orderByList?.call(Companion.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Companion] by its [id] or null if no such row exists.
  Future<Companion?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Companion>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Companion]s in the list and returns the inserted rows.
  ///
  /// The returned [Companion]s will have their `id` fields set.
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
  Future<List<Companion>> insert(
    _is.DatabaseSession session,
    List<Companion> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Companion>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Companion] and returns the inserted row.
  ///
  /// The returned [Companion] will have its `id` field set.
  Future<Companion> insertRow(
    _is.DatabaseSession session,
    Companion row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Companion>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Companion]s in the list and returns the resulting rows.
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
  /// The returned [Companion]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Companion>> upsert(
    _is.DatabaseSession session,
    List<Companion> rows, {
    required _is.ColumnSelections<CompanionTable> conflictColumns,
    _is.ColumnSelections<CompanionTable>? updateColumns,
    _is.WhereExpressionBuilder<CompanionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Companion>(
      rows,
      conflictColumns: conflictColumns(Companion.t),
      updateColumns: updateColumns?.call(Companion.t),
      updateWhere: updateWhere?.call(Companion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Companion] and returns the resulting row.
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
  /// The returned [Companion] will have its `id` field set.
  Future<Companion?> upsertRow(
    _is.DatabaseSession session,
    Companion row, {
    required _is.ColumnSelections<CompanionTable> conflictColumns,
    _is.ColumnSelections<CompanionTable>? updateColumns,
    _is.WhereExpressionBuilder<CompanionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Companion>(
      row,
      conflictColumns: conflictColumns(Companion.t),
      updateColumns: updateColumns?.call(Companion.t),
      updateWhere: updateWhere?.call(Companion.t),
      transaction: transaction,
    );
  }

  /// Updates all [Companion]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Companion>> update(
    _is.DatabaseSession session,
    List<Companion> rows, {
    _is.ColumnSelections<CompanionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Companion>(
      rows,
      columns: columns?.call(Companion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Companion]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Companion> updateRow(
    _is.DatabaseSession session,
    Companion row, {
    _is.ColumnSelections<CompanionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Companion>(
      row,
      columns: columns?.call(Companion.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Companion] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Companion?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CompanionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Companion>(
      id,
      columnValues: columnValues(Companion.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Companion]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Companion>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CompanionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CompanionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CompanionTable>? orderBy,
    _is.OrderByListBuilder<CompanionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Companion>(
      columnValues: columnValues(Companion.t.updateTable),
      where: where(Companion.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Companion.t),
      orderByList: orderByList?.call(Companion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Companion]s in the list and returns the deleted rows.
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
  Future<List<Companion>> delete(
    _is.DatabaseSession session,
    List<Companion> rows, {
    _is.OrderByBuilder<CompanionTable>? orderBy,
    _is.OrderByListBuilder<CompanionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Companion>(
      rows,
      orderBy: orderBy?.call(Companion.t),
      orderByList: orderByList?.call(Companion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Companion].
  Future<Companion> deleteRow(
    _is.DatabaseSession session,
    Companion row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Companion>(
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
  Future<List<Companion>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CompanionTable> where,
    _is.OrderByBuilder<CompanionTable>? orderBy,
    _is.OrderByListBuilder<CompanionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Companion>(
      where: where(Companion.t),
      orderBy: orderBy?.call(Companion.t),
      orderByList: orderByList?.call(Companion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CompanionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Companion>(
      where: where?.call(Companion.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Companion] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CompanionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Companion>(
      where: where(Companion.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
