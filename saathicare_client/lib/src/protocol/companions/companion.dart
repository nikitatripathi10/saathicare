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

/// Registered companion profile in the SaathiCare Care Network.
abstract class Companion
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['verified']),
      active: jsonSerialization['active'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['active']),
      completedVisits: jsonSerialization['completedVisits'] as int?,
      ratingSum: jsonSerialization['ratingSum'] as int?,
      ratingCount: jsonSerialization['ratingCount'] as int?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [Companion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
