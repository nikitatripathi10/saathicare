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
import '../bookings/booking_urgency.dart' as _iidvlm3h;
import '../bookings/service_category.dart' as _igbgqk6q;

/// Input payload submitted by a family to create a new companion booking.
abstract class CreateBookingRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CreateBookingRequest._({
    required this.patientFirstName,
    required this.hospital,
    required this.visitAt,
    required this.helpNeeded,
    this.note,
    _igbgqk6q.ServiceCategory? category,
    _iidvlm3h.BookingUrgency? urgency,
  }) : category = category ?? _igbgqk6q.ServiceCategory.hospital,
       urgency = urgency ?? _iidvlm3h.BookingUrgency.standard;

  factory CreateBookingRequest({
    required String patientFirstName,
    required String hospital,
    required DateTime visitAt,
    required String helpNeeded,
    String? note,
    _igbgqk6q.ServiceCategory? category,
    _iidvlm3h.BookingUrgency? urgency,
  }) = _CreateBookingRequestImpl;

  factory CreateBookingRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CreateBookingRequest(
      patientFirstName: jsonSerialization['patientFirstName'] as String,
      hospital: jsonSerialization['hospital'] as String,
      visitAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['visitAt'],
      ),
      helpNeeded: jsonSerialization['helpNeeded'] as String,
      note: jsonSerialization['note'] as String?,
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
    );
  }

  String patientFirstName;

  String hospital;

  DateTime visitAt;

  String helpNeeded;

  String? note;

  _igbgqk6q.ServiceCategory category;

  _iidvlm3h.BookingUrgency urgency;

  /// Returns a shallow copy of this [CreateBookingRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CreateBookingRequest copyWith({
    String? patientFirstName,
    String? hospital,
    DateTime? visitAt,
    String? helpNeeded,
    String? note,
    _igbgqk6q.ServiceCategory? category,
    _iidvlm3h.BookingUrgency? urgency,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CreateBookingRequest',
      'patientFirstName': patientFirstName,
      'hospital': hospital,
      'visitAt': visitAt.toJson(),
      'helpNeeded': helpNeeded,
      if (note != null) 'note': note,
      'category': category.toJson(),
      'urgency': urgency.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CreateBookingRequest',
      'patientFirstName': patientFirstName,
      'hospital': hospital,
      'visitAt': visitAt.toJson(),
      'helpNeeded': helpNeeded,
      if (note != null) 'note': note,
      'category': category.toJson(),
      'urgency': urgency.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CreateBookingRequestImpl extends CreateBookingRequest {
  _CreateBookingRequestImpl({
    required String patientFirstName,
    required String hospital,
    required DateTime visitAt,
    required String helpNeeded,
    String? note,
    _igbgqk6q.ServiceCategory? category,
    _iidvlm3h.BookingUrgency? urgency,
  }) : super._(
         patientFirstName: patientFirstName,
         hospital: hospital,
         visitAt: visitAt,
         helpNeeded: helpNeeded,
         note: note,
         category: category,
         urgency: urgency,
       );

  /// Returns a shallow copy of this [CreateBookingRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CreateBookingRequest copyWith({
    String? patientFirstName,
    String? hospital,
    DateTime? visitAt,
    String? helpNeeded,
    Object? note = _Undefined,
    _igbgqk6q.ServiceCategory? category,
    _iidvlm3h.BookingUrgency? urgency,
  }) {
    return CreateBookingRequest(
      patientFirstName: patientFirstName ?? this.patientFirstName,
      hospital: hospital ?? this.hospital,
      visitAt: visitAt ?? this.visitAt,
      helpNeeded: helpNeeded ?? this.helpNeeded,
      note: note is String? ? note : this.note,
      category: category ?? this.category,
      urgency: urgency ?? this.urgency,
    );
  }
}
