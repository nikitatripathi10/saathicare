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
import '../bookings/service_category.dart' as _igbgqk6q;

/// Aggregate booking count for a single service category.
abstract class CategoryStat
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CategoryStat._({
    required this.category,
    required this.count,
  });

  factory CategoryStat({
    required _igbgqk6q.ServiceCategory category,
    required int count,
  }) = _CategoryStatImpl;

  factory CategoryStat.fromJson(Map<String, dynamic> jsonSerialization) {
    return CategoryStat(
      category: _igbgqk6q.ServiceCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      count: jsonSerialization['count'] as int,
    );
  }

  _igbgqk6q.ServiceCategory category;

  int count;

  /// Returns a shallow copy of this [CategoryStat]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CategoryStat copyWith({
    _igbgqk6q.ServiceCategory? category,
    int? count,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CategoryStat',
      'category': category.toJson(),
      'count': count,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CategoryStat',
      'category': category.toJson(),
      'count': count,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CategoryStatImpl extends CategoryStat {
  _CategoryStatImpl({
    required _igbgqk6q.ServiceCategory category,
    required int count,
  }) : super._(
         category: category,
         count: count,
       );

  /// Returns a shallow copy of this [CategoryStat]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CategoryStat copyWith({
    _igbgqk6q.ServiceCategory? category,
    int? count,
  }) {
    return CategoryStat(
      category: category ?? this.category,
      count: count ?? this.count,
    );
  }
}
