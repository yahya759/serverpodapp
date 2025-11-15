/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;

abstract class Math implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Math._({
    this.id,
    required this.numOne,
    required this.numTwo,
  });

  factory Math({
    int? id,
    required int numOne,
    required int numTwo,
  }) = _MathImpl;

  factory Math.fromJson(Map<String, dynamic> jsonSerialization) {
    return Math(
      id: jsonSerialization['id'] as int?,
      numOne: jsonSerialization['numOne'] as int,
      numTwo: jsonSerialization['numTwo'] as int,
    );
  }

  static final t = MathTable();

  static const db = MathRepository._();

  @override
  int? id;

  int numOne;

  int numTwo;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Math]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Math copyWith({
    int? id,
    int? numOne,
    int? numTwo,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'numOne': numOne,
      'numTwo': numTwo,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'numOne': numOne,
      'numTwo': numTwo,
    };
  }

  static MathInclude include() {
    return MathInclude._();
  }

  static MathIncludeList includeList({
    _i1.WhereExpressionBuilder<MathTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<MathTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<MathTable>? orderByList,
    MathInclude? include,
  }) {
    return MathIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Math.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Math.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MathImpl extends Math {
  _MathImpl({
    int? id,
    required int numOne,
    required int numTwo,
  }) : super._(
          id: id,
          numOne: numOne,
          numTwo: numTwo,
        );

  /// Returns a shallow copy of this [Math]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Math copyWith({
    Object? id = _Undefined,
    int? numOne,
    int? numTwo,
  }) {
    return Math(
      id: id is int? ? id : this.id,
      numOne: numOne ?? this.numOne,
      numTwo: numTwo ?? this.numTwo,
    );
  }
}

class MathTable extends _i1.Table<int?> {
  MathTable({super.tableRelation}) : super(tableName: 'math') {
    numOne = _i1.ColumnInt(
      'numOne',
      this,
    );
    numTwo = _i1.ColumnInt(
      'numTwo',
      this,
    );
  }

  late final _i1.ColumnInt numOne;

  late final _i1.ColumnInt numTwo;

  @override
  List<_i1.Column> get columns => [
        id,
        numOne,
        numTwo,
      ];
}

class MathInclude extends _i1.IncludeObject {
  MathInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Math.t;
}

class MathIncludeList extends _i1.IncludeList {
  MathIncludeList._({
    _i1.WhereExpressionBuilder<MathTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Math.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Math.t;
}

class MathRepository {
  const MathRepository._();

  /// Returns a list of [Math]s matching the given query parameters.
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
  Future<List<Math>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<MathTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<MathTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<MathTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<Math>(
      where: where?.call(Math.t),
      orderBy: orderBy?.call(Math.t),
      orderByList: orderByList?.call(Math.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [Math] matching the given query parameters.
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
  Future<Math?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<MathTable>? where,
    int? offset,
    _i1.OrderByBuilder<MathTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<MathTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<Math>(
      where: where?.call(Math.t),
      orderBy: orderBy?.call(Math.t),
      orderByList: orderByList?.call(Math.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [Math] by its [id] or null if no such row exists.
  Future<Math?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<Math>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [Math]s in the list and returns the inserted rows.
  ///
  /// The returned [Math]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Math>> insert(
    _i1.Session session,
    List<Math> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Math>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Math] and returns the inserted row.
  ///
  /// The returned [Math] will have its `id` field set.
  Future<Math> insertRow(
    _i1.Session session,
    Math row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Math>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Math]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Math>> update(
    _i1.Session session,
    List<Math> rows, {
    _i1.ColumnSelections<MathTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Math>(
      rows,
      columns: columns?.call(Math.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Math]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Math> updateRow(
    _i1.Session session,
    Math row, {
    _i1.ColumnSelections<MathTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Math>(
      row,
      columns: columns?.call(Math.t),
      transaction: transaction,
    );
  }

  /// Deletes all [Math]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Math>> delete(
    _i1.Session session,
    List<Math> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Math>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Math].
  Future<Math> deleteRow(
    _i1.Session session,
    Math row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Math>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Math>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<MathTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Math>(
      where: where(Math.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<MathTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Math>(
      where: where?.call(Math.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
