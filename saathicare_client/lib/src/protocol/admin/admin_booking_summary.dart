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
import '../bookings/booking_status.dart' as _ilk1qg37;
import '../bookings/booking_urgency.dart' as _iidvlm3h;
import '../bookings/service_category.dart' as _igbgqk6q;

/// Masked booking row shown inside the Operations Admin Console.
/// Masks the private tracking code so sensitive details stay protected.
abstract class AdminBookingSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AdminBookingSummary._({
    required this.id,
    required this.maskedCode,
    required this.category,
    required this.urgency,
    required this.hospital,
    required this.visitAt,
    required this.helpNeeded,
    this.helperName,
    required this.status,
    required this.sosTriggered,
    this.sosNote,
    this.rating,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AdminBookingSummary({
    required int id,
    required String maskedCode,
    required _igbgqk6q.ServiceCategory category,
    required _iidvlm3h.BookingUrgency urgency,
    required String hospital,
    required DateTime visitAt,
    required String helpNeeded,
    String? helperName,
    required _ilk1qg37.BookingStatus status,
    required bool sosTriggered,
    String? sosNote,
    int? rating,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _AdminBookingSummaryImpl;

  factory AdminBookingSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return AdminBookingSummary(
      id: jsonSerialization['id'] as int,
      maskedCode: jsonSerialization['maskedCode'] as String,
      category: _igbgqk6q.ServiceCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      urgency: _iidvlm3h.BookingUrgency.fromJson(
        (jsonSerialization['urgency'] as String),
      ),
      hospital: jsonSerialization['hospital'] as String,
      visitAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['visitAt'],
      ),
      helpNeeded: jsonSerialization['helpNeeded'] as String,
      helperName: jsonSerialization['helperName'] as String?,
      status: _ilk1qg37.BookingStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      sosTriggered: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['sosTriggered'],
      ),
      sosNote: jsonSerialization['sosNote'] as String?,
      rating: jsonSerialization['rating'] as int?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  int id;

  String maskedCode;

  _igbgqk6q.ServiceCategory category;

  _iidvlm3h.BookingUrgency urgency;

  String hospital;

  DateTime visitAt;

  String helpNeeded;

  String? helperName;

  _ilk1qg37.BookingStatus status;

  bool sosTriggered;

  String? sosNote;

  int? rating;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [AdminBookingSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AdminBookingSummary copyWith({
    int? id,
    String? maskedCode,
    _igbgqk6q.ServiceCategory? category,
    _iidvlm3h.BookingUrgency? urgency,
    String? hospital,
    DateTime? visitAt,
    String? helpNeeded,
    String? helperName,
    _ilk1qg37.BookingStatus? status,
    bool? sosTriggered,
    String? sosNote,
    int? rating,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AdminBookingSummary',
      'id': id,
      'maskedCode': maskedCode,
      'category': category.toJson(),
      'urgency': urgency.toJson(),
      'hospital': hospital,
      'visitAt': visitAt.toJson(),
      'helpNeeded': helpNeeded,
      if (helperName != null) 'helperName': helperName,
      'status': status.toJson(),
      'sosTriggered': sosTriggered,
      if (sosNote != null) 'sosNote': sosNote,
      if (rating != null) 'rating': rating,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AdminBookingSummary',
      'id': id,
      'maskedCode': maskedCode,
      'category': category.toJson(),
      'urgency': urgency.toJson(),
      'hospital': hospital,
      'visitAt': visitAt.toJson(),
      'helpNeeded': helpNeeded,
      if (helperName != null) 'helperName': helperName,
      'status': status.toJson(),
      'sosTriggered': sosTriggered,
      if (sosNote != null) 'sosNote': sosNote,
      if (rating != null) 'rating': rating,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AdminBookingSummaryImpl extends AdminBookingSummary {
  _AdminBookingSummaryImpl({
    required int id,
    required String maskedCode,
    required _igbgqk6q.ServiceCategory category,
    required _iidvlm3h.BookingUrgency urgency,
    required String hospital,
    required DateTime visitAt,
    required String helpNeeded,
    String? helperName,
    required _ilk1qg37.BookingStatus status,
    required bool sosTriggered,
    String? sosNote,
    int? rating,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         maskedCode: maskedCode,
         category: category,
         urgency: urgency,
         hospital: hospital,
         visitAt: visitAt,
         helpNeeded: helpNeeded,
         helperName: helperName,
         status: status,
         sosTriggered: sosTriggered,
         sosNote: sosNote,
         rating: rating,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [AdminBookingSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AdminBookingSummary copyWith({
    int? id,
    String? maskedCode,
    _igbgqk6q.ServiceCategory? category,
    _iidvlm3h.BookingUrgency? urgency,
    String? hospital,
    DateTime? visitAt,
    String? helpNeeded,
    Object? helperName = _Undefined,
    _ilk1qg37.BookingStatus? status,
    bool? sosTriggered,
    Object? sosNote = _Undefined,
    Object? rating = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AdminBookingSummary(
      id: id ?? this.id,
      maskedCode: maskedCode ?? this.maskedCode,
      category: category ?? this.category,
      urgency: urgency ?? this.urgency,
      hospital: hospital ?? this.hospital,
      visitAt: visitAt ?? this.visitAt,
      helpNeeded: helpNeeded ?? this.helpNeeded,
      helperName: helperName is String? ? helperName : this.helperName,
      status: status ?? this.status,
      sosTriggered: sosTriggered ?? this.sosTriggered,
      sosNote: sosNote is String? ? sosNote : this.sosNote,
      rating: rating is int? ? rating : this.rating,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
