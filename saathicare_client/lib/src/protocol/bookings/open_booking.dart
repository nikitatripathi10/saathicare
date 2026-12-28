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

/// Privacy-safe projection of an open booking shown on the Companion Dashboard.
/// Intentionally omits booking code, care recipient name, and family note at the API boundary.
abstract class OpenBooking
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OpenBooking._({
    required this.id,
    _igbgqk6q.ServiceCategory? category,
    _iidvlm3h.BookingUrgency? urgency,
    required this.hospital,
    required this.visitAt,
    required this.helpNeeded,
    required this.status,
  }) : category = category ?? _igbgqk6q.ServiceCategory.hospital,
       urgency = urgency ?? _iidvlm3h.BookingUrgency.standard;

  factory OpenBooking({
    required int id,
    _igbgqk6q.ServiceCategory? category,
    _iidvlm3h.BookingUrgency? urgency,
    required String hospital,
    required DateTime visitAt,
    required String helpNeeded,
    required _ilk1qg37.BookingStatus status,
  }) = _OpenBookingImpl;

  factory OpenBooking.fromJson(Map<String, dynamic> jsonSerialization) {
    return OpenBooking(
      id: jsonSerialization['id'] as int,
      category: jsonSerialization['category'] == null
          ? null
          : _igbgqk6q.ServiceCategory.fromJson(
              (jsonSerialization['category'] as String),
            ),
      urgency: jsonSerialization['urgency'] == null
          ? null
          : _iidvlm3h.BookingUrgency.fromJson(
              (jsonSerialization['urgency'] as String),
            ),
      hospital: jsonSerialization['hospital'] as String,
      visitAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['visitAt'],
      ),
      helpNeeded: jsonSerialization['helpNeeded'] as String,
      status: _ilk1qg37.BookingStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
    );
  }

  int id;

  _igbgqk6q.ServiceCategory category;

  _iidvlm3h.BookingUrgency urgency;

  String hospital;

  DateTime visitAt;

  String helpNeeded;

  _ilk1qg37.BookingStatus status;

  /// Returns a shallow copy of this [OpenBooking]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OpenBooking copyWith({
    int? id,
    _igbgqk6q.ServiceCategory? category,
    _iidvlm3h.BookingUrgency? urgency,
    String? hospital,
    DateTime? visitAt,
    String? helpNeeded,
    _ilk1qg37.BookingStatus? status,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OpenBooking',
      'id': id,
      'category': category.toJson(),
      'urgency': urgency.toJson(),
      'hospital': hospital,
      'visitAt': visitAt.toJson(),
      'helpNeeded': helpNeeded,
      'status': status.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OpenBooking',
      'id': id,
      'category': category.toJson(),
      'urgency': urgency.toJson(),
      'hospital': hospital,
      'visitAt': visitAt.toJson(),
      'helpNeeded': helpNeeded,
      'status': status.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _OpenBookingImpl extends OpenBooking {
  _OpenBookingImpl({
    required int id,
    _igbgqk6q.ServiceCategory? category,
    _iidvlm3h.BookingUrgency? urgency,
    required String hospital,
    required DateTime visitAt,
    required String helpNeeded,
    required _ilk1qg37.BookingStatus status,
  }) : super._(
         id: id,
         category: category,
         urgency: urgency,
         hospital: hospital,
         visitAt: visitAt,
         helpNeeded: helpNeeded,
         status: status,
       );

  /// Returns a shallow copy of this [OpenBooking]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OpenBooking copyWith({
    int? id,
    _igbgqk6q.ServiceCategory? category,
    _iidvlm3h.BookingUrgency? urgency,
    String? hospital,
    DateTime? visitAt,
    String? helpNeeded,
    _ilk1qg37.BookingStatus? status,
  }) {
    return OpenBooking(
      id: id ?? this.id,
      category: category ?? this.category,
      urgency: urgency ?? this.urgency,
      hospital: hospital ?? this.hospital,
      visitAt: visitAt ?? this.visitAt,
      helpNeeded: helpNeeded ?? this.helpNeeded,
      status: status ?? this.status,
    );
  }
}
