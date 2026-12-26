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

/// A full hospital companion booking record stored in PostgreSQL.
/// Only returned to the family (via create or getByCode / watchBooking).
/// Never returned directly by helper-facing endpoints.
abstract class Booking
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Booking._({
    this.id,
    required this.code,
    required this.patientFirstName,
    required this.hospital,
    required this.visitAt,
    required this.helpNeeded,
    this.note,
    this.helperName,
    _ilk1qg37.BookingStatus? status,
    required this.createdAt,
    this.acceptedAt,
    this.reachedAt,
    this.inQueueAt,
    this.withDoctorAt,
    this.doneAt,
    required this.updatedAt,
  }) : status = status ?? _ilk1qg37.BookingStatus.requested;

  factory Booking({
    int? id,
    required String code,
    required String patientFirstName,
    required String hospital,
    required DateTime visitAt,
    required String helpNeeded,
    String? note,
    String? helperName,
    _ilk1qg37.BookingStatus? status,
    required DateTime createdAt,
    DateTime? acceptedAt,
    DateTime? reachedAt,
    DateTime? inQueueAt,
    DateTime? withDoctorAt,
    DateTime? doneAt,
    required DateTime updatedAt,
  }) = _BookingImpl;

  factory Booking.fromJson(Map<String, dynamic> jsonSerialization) {
    return Booking(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      patientFirstName: jsonSerialization['patientFirstName'] as String,
      hospital: jsonSerialization['hospital'] as String,
      visitAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['visitAt'],
      ),
      helpNeeded: jsonSerialization['helpNeeded'] as String,
      note: jsonSerialization['note'] as String?,
      helperName: jsonSerialization['helperName'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _ilk1qg37.BookingStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      acceptedAt: jsonSerialization['acceptedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['acceptedAt'],
            ),
      reachedAt: jsonSerialization['reachedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['reachedAt']),
      inQueueAt: jsonSerialization['inQueueAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['inQueueAt']),
      withDoctorAt: jsonSerialization['withDoctorAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['withDoctorAt'],
            ),
      doneAt: jsonSerialization['doneAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['doneAt']),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Hard-to-guess unique tracking code shown only to the family (e.g. SC-7K4M-9P2X).
  String code;

  /// Patient's first name only (prototype — dummy data only).
  String patientFirstName;

  /// Hospital name where accompaniment is needed.
  String hospital;

  /// Scheduled date and time for the hospital visit (stored in UTC).
  DateTime visitAt;

  /// Type of assistance requested (e.g. Wheelchair assistance, OPD queue guide).
  String helpNeeded;

  /// Optional short non-medical note (e.g. meeting gate or landmark).
  String? note;

  /// Name of the helper who accepted this booking.
  String? helperName;

  /// Current lifecycle status.
  _ilk1qg37.BookingStatus status;

  /// Timestamps recorded for each lifecycle step.
  DateTime createdAt;

  DateTime? acceptedAt;

  DateTime? reachedAt;

  DateTime? inQueueAt;

  DateTime? withDoctorAt;

  DateTime? doneAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Booking]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Booking copyWith({
    int? id,
    String? code,
    String? patientFirstName,
    String? hospital,
    DateTime? visitAt,
    String? helpNeeded,
    String? note,
    String? helperName,
    _ilk1qg37.BookingStatus? status,
    DateTime? createdAt,
    DateTime? acceptedAt = const _isc.$UndefinedDateTime(),
    DateTime? reachedAt = const _isc.$UndefinedDateTime(),
    DateTime? inQueueAt = const _isc.$UndefinedDateTime(),
    DateTime? withDoctorAt = const _isc.$UndefinedDateTime(),
    DateTime? doneAt = const _isc.$UndefinedDateTime(),
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Booking',
      if (id != null) 'id': id,
      'code': code,
      'patientFirstName': patientFirstName,
      'hospital': hospital,
      'visitAt': visitAt.toJson(),
      'helpNeeded': helpNeeded,
      if (note != null) 'note': note,
      if (helperName != null) 'helperName': helperName,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      if (acceptedAt != null) 'acceptedAt': acceptedAt?.toJson(),
      if (reachedAt != null) 'reachedAt': reachedAt?.toJson(),
      if (inQueueAt != null) 'inQueueAt': inQueueAt?.toJson(),
      if (withDoctorAt != null) 'withDoctorAt': withDoctorAt?.toJson(),
      if (doneAt != null) 'doneAt': doneAt?.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Booking',
      if (id != null) 'id': id,
      'code': code,
      'patientFirstName': patientFirstName,
      'hospital': hospital,
      'visitAt': visitAt.toJson(),
      'helpNeeded': helpNeeded,
      if (note != null) 'note': note,
      if (helperName != null) 'helperName': helperName,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      if (acceptedAt != null) 'acceptedAt': acceptedAt?.toJson(),
      if (reachedAt != null) 'reachedAt': reachedAt?.toJson(),
      if (inQueueAt != null) 'inQueueAt': inQueueAt?.toJson(),
      if (withDoctorAt != null) 'withDoctorAt': withDoctorAt?.toJson(),
      if (doneAt != null) 'doneAt': doneAt?.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BookingImpl extends Booking {
  _BookingImpl({
    int? id,
    required String code,
    required String patientFirstName,
    required String hospital,
    required DateTime visitAt,
    required String helpNeeded,
    String? note,
    String? helperName,
    _ilk1qg37.BookingStatus? status,
    required DateTime createdAt,
    DateTime? acceptedAt,
    DateTime? reachedAt,
    DateTime? inQueueAt,
    DateTime? withDoctorAt,
    DateTime? doneAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         code: code,
         patientFirstName: patientFirstName,
         hospital: hospital,
         visitAt: visitAt,
         helpNeeded: helpNeeded,
         note: note,
         helperName: helperName,
         status: status,
         createdAt: createdAt,
         acceptedAt: acceptedAt,
         reachedAt: reachedAt,
         inQueueAt: inQueueAt,
         withDoctorAt: withDoctorAt,
         doneAt: doneAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Booking]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Booking copyWith({
    Object? id = _Undefined,
    String? code,
    String? patientFirstName,
    String? hospital,
    DateTime? visitAt,
    String? helpNeeded,
    Object? note = _Undefined,
    Object? helperName = _Undefined,
    _ilk1qg37.BookingStatus? status,
    DateTime? createdAt,
    DateTime? acceptedAt = const _isc.$UndefinedDateTime(),
    DateTime? reachedAt = const _isc.$UndefinedDateTime(),
    DateTime? inQueueAt = const _isc.$UndefinedDateTime(),
    DateTime? withDoctorAt = const _isc.$UndefinedDateTime(),
    DateTime? doneAt = const _isc.$UndefinedDateTime(),
    DateTime? updatedAt,
  }) {
    return Booking(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      patientFirstName: patientFirstName ?? this.patientFirstName,
      hospital: hospital ?? this.hospital,
      visitAt: visitAt ?? this.visitAt,
      helpNeeded: helpNeeded ?? this.helpNeeded,
      note: note is String? ? note : this.note,
      helperName: helperName is String? ? helperName : this.helperName,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      acceptedAt: acceptedAt is _isc.UndefinedSentinel
          ? this.acceptedAt
          : acceptedAt,
      reachedAt: reachedAt is _isc.UndefinedSentinel
          ? this.reachedAt
          : reachedAt,
      inQueueAt: inQueueAt is _isc.UndefinedSentinel
          ? this.inQueueAt
          : inQueueAt,
      withDoctorAt: withDoctorAt is _isc.UndefinedSentinel
          ? this.withDoctorAt
          : withDoctorAt,
      doneAt: doneAt is _isc.UndefinedSentinel ? this.doneAt : doneAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
