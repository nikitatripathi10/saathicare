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

/// A full SaathiCare companion booking record stored in PostgreSQL.
/// Only returned to the family (via create, getByCode, watchBooking).
/// Never returned directly by companion-facing endpoints.
abstract class Booking
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Booking._({
    this.id,
    required this.code,
    required this.patientFirstName,
    _igbgqk6q.ServiceCategory? category,
    _iidvlm3h.BookingUrgency? urgency,
    required this.hospital,
    required this.visitAt,
    required this.helpNeeded,
    this.note,
    this.helperName,
    this.estimatedMinutes,
    _ilk1qg37.BookingStatus? status,
    this.rating,
    this.reviewComment,
    this.ratedAt,
    this.cancelledAt,
    this.cancelReason,
    bool? sosTriggered,
    this.sosNote,
    this.sosTriggeredAt,
    this.sosResolvedAt,
    required this.createdAt,
    this.acceptedAt,
    this.reachedAt,
    this.inQueueAt,
    this.withDoctorAt,
    this.doneAt,
    required this.updatedAt,
  }) : category = category ?? _igbgqk6q.ServiceCategory.hospital,
       urgency = urgency ?? _iidvlm3h.BookingUrgency.standard,
       status = status ?? _ilk1qg37.BookingStatus.requested,
       sosTriggered = sosTriggered ?? false;

  factory Booking({
    int? id,
    required String code,
    required String patientFirstName,
    _igbgqk6q.ServiceCategory? category,
    _iidvlm3h.BookingUrgency? urgency,
    required String hospital,
    required DateTime visitAt,
    required String helpNeeded,
    String? note,
    String? helperName,
    int? estimatedMinutes,
    _ilk1qg37.BookingStatus? status,
    int? rating,
    String? reviewComment,
    DateTime? ratedAt,
    DateTime? cancelledAt,
    String? cancelReason,
    bool? sosTriggered,
    String? sosNote,
    DateTime? sosTriggeredAt,
    DateTime? sosResolvedAt,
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
      note: jsonSerialization['note'] as String?,
      helperName: jsonSerialization['helperName'] as String?,
      estimatedMinutes: jsonSerialization['estimatedMinutes'] as int?,
      status: jsonSerialization['status'] == null
          ? null
          : _ilk1qg37.BookingStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      rating: jsonSerialization['rating'] as int?,
      reviewComment: jsonSerialization['reviewComment'] as String?,
      ratedAt: jsonSerialization['ratedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['ratedAt']),
      cancelledAt: jsonSerialization['cancelledAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['cancelledAt'],
            ),
      cancelReason: jsonSerialization['cancelReason'] as String?,
      sosTriggered: jsonSerialization['sosTriggered'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['sosTriggered']),
      sosNote: jsonSerialization['sosNote'] as String?,
      sosTriggeredAt: jsonSerialization['sosTriggeredAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['sosTriggeredAt'],
            ),
      sosResolvedAt: jsonSerialization['sosResolvedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['sosResolvedAt'],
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

  /// Care recipient's first name only.
  String patientFirstName;

  /// Service category (hospital, bank, groceries, travel, techHelp, checkin).
  _igbgqk6q.ServiceCategory category;

  /// Urgency level (standard or priority).
  _iidvlm3h.BookingUrgency urgency;

  /// Destination or location name (hospital, bank, store, airport, or home area).
  String hospital;

  /// Scheduled date and time for the visit (stored in UTC).
  DateTime visitAt;

  /// Type of assistance requested.
  String helpNeeded;

  /// Optional short note (e.g. meeting gate or landmark).
  String? note;

  /// Name of the companion who accepted this booking.
  String? helperName;

  /// Optional live ETA in minutes shared by the companion.
  int? estimatedMinutes;

  /// Current lifecycle status.
  _ilk1qg37.BookingStatus status;

  /// Optional family rating (1-5) and review after completion.
  int? rating;

  String? reviewComment;

  DateTime? ratedAt;

  /// Cancellation metadata.
  DateTime? cancelledAt;

  String? cancelReason;

  /// Emergency SOS alert state.
  bool sosTriggered;

  String? sosNote;

  DateTime? sosTriggeredAt;

  DateTime? sosResolvedAt;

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
    _igbgqk6q.ServiceCategory? category,
    _iidvlm3h.BookingUrgency? urgency,
    String? hospital,
    DateTime? visitAt,
    String? helpNeeded,
    String? note,
    String? helperName,
    int? estimatedMinutes,
    _ilk1qg37.BookingStatus? status,
    int? rating,
    String? reviewComment,
    DateTime? ratedAt = const _isc.$UndefinedDateTime(),
    DateTime? cancelledAt = const _isc.$UndefinedDateTime(),
    String? cancelReason,
    bool? sosTriggered,
    String? sosNote,
    DateTime? sosTriggeredAt = const _isc.$UndefinedDateTime(),
    DateTime? sosResolvedAt = const _isc.$UndefinedDateTime(),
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
      'category': category.toJson(),
      'urgency': urgency.toJson(),
      'hospital': hospital,
      'visitAt': visitAt.toJson(),
      'helpNeeded': helpNeeded,
      if (note != null) 'note': note,
      if (helperName != null) 'helperName': helperName,
      if (estimatedMinutes != null) 'estimatedMinutes': estimatedMinutes,
      'status': status.toJson(),
      if (rating != null) 'rating': rating,
      if (reviewComment != null) 'reviewComment': reviewComment,
      if (ratedAt != null) 'ratedAt': ratedAt?.toJson(),
      if (cancelledAt != null) 'cancelledAt': cancelledAt?.toJson(),
      if (cancelReason != null) 'cancelReason': cancelReason,
      'sosTriggered': sosTriggered,
      if (sosNote != null) 'sosNote': sosNote,
      if (sosTriggeredAt != null) 'sosTriggeredAt': sosTriggeredAt?.toJson(),
      if (sosResolvedAt != null) 'sosResolvedAt': sosResolvedAt?.toJson(),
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
      'category': category.toJson(),
      'urgency': urgency.toJson(),
      'hospital': hospital,
      'visitAt': visitAt.toJson(),
      'helpNeeded': helpNeeded,
      if (note != null) 'note': note,
      if (helperName != null) 'helperName': helperName,
      if (estimatedMinutes != null) 'estimatedMinutes': estimatedMinutes,
      'status': status.toJson(),
      if (rating != null) 'rating': rating,
      if (reviewComment != null) 'reviewComment': reviewComment,
      if (ratedAt != null) 'ratedAt': ratedAt?.toJson(),
      if (cancelledAt != null) 'cancelledAt': cancelledAt?.toJson(),
      if (cancelReason != null) 'cancelReason': cancelReason,
      'sosTriggered': sosTriggered,
      if (sosNote != null) 'sosNote': sosNote,
      if (sosTriggeredAt != null) 'sosTriggeredAt': sosTriggeredAt?.toJson(),
      if (sosResolvedAt != null) 'sosResolvedAt': sosResolvedAt?.toJson(),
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
    _igbgqk6q.ServiceCategory? category,
    _iidvlm3h.BookingUrgency? urgency,
    required String hospital,
    required DateTime visitAt,
    required String helpNeeded,
    String? note,
    String? helperName,
    int? estimatedMinutes,
    _ilk1qg37.BookingStatus? status,
    int? rating,
    String? reviewComment,
    DateTime? ratedAt,
    DateTime? cancelledAt,
    String? cancelReason,
    bool? sosTriggered,
    String? sosNote,
    DateTime? sosTriggeredAt,
    DateTime? sosResolvedAt,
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
         category: category,
         urgency: urgency,
         hospital: hospital,
         visitAt: visitAt,
         helpNeeded: helpNeeded,
         note: note,
         helperName: helperName,
         estimatedMinutes: estimatedMinutes,
         status: status,
         rating: rating,
         reviewComment: reviewComment,
         ratedAt: ratedAt,
         cancelledAt: cancelledAt,
         cancelReason: cancelReason,
         sosTriggered: sosTriggered,
         sosNote: sosNote,
         sosTriggeredAt: sosTriggeredAt,
         sosResolvedAt: sosResolvedAt,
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
    _igbgqk6q.ServiceCategory? category,
    _iidvlm3h.BookingUrgency? urgency,
    String? hospital,
    DateTime? visitAt,
    String? helpNeeded,
    Object? note = _Undefined,
    Object? helperName = _Undefined,
    Object? estimatedMinutes = _Undefined,
    _ilk1qg37.BookingStatus? status,
    Object? rating = _Undefined,
    Object? reviewComment = _Undefined,
    DateTime? ratedAt = const _isc.$UndefinedDateTime(),
    DateTime? cancelledAt = const _isc.$UndefinedDateTime(),
    Object? cancelReason = _Undefined,
    bool? sosTriggered,
    Object? sosNote = _Undefined,
    DateTime? sosTriggeredAt = const _isc.$UndefinedDateTime(),
    DateTime? sosResolvedAt = const _isc.$UndefinedDateTime(),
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
      category: category ?? this.category,
      urgency: urgency ?? this.urgency,
      hospital: hospital ?? this.hospital,
      visitAt: visitAt ?? this.visitAt,
      helpNeeded: helpNeeded ?? this.helpNeeded,
      note: note is String? ? note : this.note,
      helperName: helperName is String? ? helperName : this.helperName,
      estimatedMinutes: estimatedMinutes is int?
          ? estimatedMinutes
          : this.estimatedMinutes,
      status: status ?? this.status,
      rating: rating is int? ? rating : this.rating,
      reviewComment: reviewComment is String?
          ? reviewComment
          : this.reviewComment,
      ratedAt: ratedAt is _isc.UndefinedSentinel ? this.ratedAt : ratedAt,
      cancelledAt: cancelledAt is _isc.UndefinedSentinel
          ? this.cancelledAt
          : cancelledAt,
      cancelReason: cancelReason is String? ? cancelReason : this.cancelReason,
      sosTriggered: sosTriggered ?? this.sosTriggered,
      sosNote: sosNote is String? ? sosNote : this.sosNote,
      sosTriggeredAt: sosTriggeredAt is _isc.UndefinedSentinel
          ? this.sosTriggeredAt
          : sosTriggeredAt,
      sosResolvedAt: sosResolvedAt is _isc.UndefinedSentinel
          ? this.sosResolvedAt
          : sosResolvedAt,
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
