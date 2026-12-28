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

/// Privacy-safe projection returned to a companion after accepting or advancing a visit.
/// Intentionally omits booking code, care recipient name, and family note.
abstract class HelperJob
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HelperJob._({
    required this.id,
    _igbgqk6q.ServiceCategory? category,
    _iidvlm3h.BookingUrgency? urgency,
    required this.hospital,
    required this.visitAt,
    required this.helpNeeded,
    required this.status,
    this.helperName,
    this.estimatedMinutes,
    bool? sosTriggered,
    this.sosNote,
    required this.createdAt,
    this.acceptedAt,
    this.reachedAt,
    this.inQueueAt,
    this.withDoctorAt,
    this.doneAt,
    this.cancelledAt,
    required this.updatedAt,
  }) : category = category ?? _igbgqk6q.ServiceCategory.hospital,
       urgency = urgency ?? _iidvlm3h.BookingUrgency.standard,
       sosTriggered = sosTriggered ?? false;

  factory HelperJob({
    required int id,
    _igbgqk6q.ServiceCategory? category,
    _iidvlm3h.BookingUrgency? urgency,
    required String hospital,
    required DateTime visitAt,
    required String helpNeeded,
    required _ilk1qg37.BookingStatus status,
    String? helperName,
    int? estimatedMinutes,
    bool? sosTriggered,
    String? sosNote,
    required DateTime createdAt,
    DateTime? acceptedAt,
    DateTime? reachedAt,
    DateTime? inQueueAt,
    DateTime? withDoctorAt,
    DateTime? doneAt,
    DateTime? cancelledAt,
    required DateTime updatedAt,
  }) = _HelperJobImpl;

  factory HelperJob.fromJson(Map<String, dynamic> jsonSerialization) {
    return HelperJob(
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
      helperName: jsonSerialization['helperName'] as String?,
      estimatedMinutes: jsonSerialization['estimatedMinutes'] as int?,
      sosTriggered: jsonSerialization['sosTriggered'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['sosTriggered']),
      sosNote: jsonSerialization['sosNote'] as String?,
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
      cancelledAt: jsonSerialization['cancelledAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['cancelledAt'],
            ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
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

  String? helperName;

  int? estimatedMinutes;

  bool sosTriggered;

  String? sosNote;

  DateTime createdAt;

  DateTime? acceptedAt;

  DateTime? reachedAt;

  DateTime? inQueueAt;

  DateTime? withDoctorAt;

  DateTime? doneAt;

  DateTime? cancelledAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [HelperJob]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HelperJob copyWith({
    int? id,
    _igbgqk6q.ServiceCategory? category,
    _iidvlm3h.BookingUrgency? urgency,
    String? hospital,
    DateTime? visitAt,
    String? helpNeeded,
    _ilk1qg37.BookingStatus? status,
    String? helperName,
    int? estimatedMinutes,
    bool? sosTriggered,
    String? sosNote,
    DateTime? createdAt,
    DateTime? acceptedAt = const _isc.$UndefinedDateTime(),
    DateTime? reachedAt = const _isc.$UndefinedDateTime(),
    DateTime? inQueueAt = const _isc.$UndefinedDateTime(),
    DateTime? withDoctorAt = const _isc.$UndefinedDateTime(),
    DateTime? doneAt = const _isc.$UndefinedDateTime(),
    DateTime? cancelledAt = const _isc.$UndefinedDateTime(),
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HelperJob',
      'id': id,
      'category': category.toJson(),
      'urgency': urgency.toJson(),
      'hospital': hospital,
      'visitAt': visitAt.toJson(),
      'helpNeeded': helpNeeded,
      'status': status.toJson(),
      if (helperName != null) 'helperName': helperName,
      if (estimatedMinutes != null) 'estimatedMinutes': estimatedMinutes,
      'sosTriggered': sosTriggered,
      if (sosNote != null) 'sosNote': sosNote,
      'createdAt': createdAt.toJson(),
      if (acceptedAt != null) 'acceptedAt': acceptedAt?.toJson(),
      if (reachedAt != null) 'reachedAt': reachedAt?.toJson(),
      if (inQueueAt != null) 'inQueueAt': inQueueAt?.toJson(),
      if (withDoctorAt != null) 'withDoctorAt': withDoctorAt?.toJson(),
      if (doneAt != null) 'doneAt': doneAt?.toJson(),
      if (cancelledAt != null) 'cancelledAt': cancelledAt?.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HelperJob',
      'id': id,
      'category': category.toJson(),
      'urgency': urgency.toJson(),
      'hospital': hospital,
      'visitAt': visitAt.toJson(),
      'helpNeeded': helpNeeded,
      'status': status.toJson(),
      if (helperName != null) 'helperName': helperName,
      if (estimatedMinutes != null) 'estimatedMinutes': estimatedMinutes,
      'sosTriggered': sosTriggered,
      if (sosNote != null) 'sosNote': sosNote,
      'createdAt': createdAt.toJson(),
      if (acceptedAt != null) 'acceptedAt': acceptedAt?.toJson(),
      if (reachedAt != null) 'reachedAt': reachedAt?.toJson(),
      if (inQueueAt != null) 'inQueueAt': inQueueAt?.toJson(),
      if (withDoctorAt != null) 'withDoctorAt': withDoctorAt?.toJson(),
      if (doneAt != null) 'doneAt': doneAt?.toJson(),
      if (cancelledAt != null) 'cancelledAt': cancelledAt?.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HelperJobImpl extends HelperJob {
  _HelperJobImpl({
    required int id,
    _igbgqk6q.ServiceCategory? category,
    _iidvlm3h.BookingUrgency? urgency,
    required String hospital,
    required DateTime visitAt,
    required String helpNeeded,
    required _ilk1qg37.BookingStatus status,
    String? helperName,
    int? estimatedMinutes,
    bool? sosTriggered,
    String? sosNote,
    required DateTime createdAt,
    DateTime? acceptedAt,
    DateTime? reachedAt,
    DateTime? inQueueAt,
    DateTime? withDoctorAt,
    DateTime? doneAt,
    DateTime? cancelledAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         category: category,
         urgency: urgency,
         hospital: hospital,
         visitAt: visitAt,
         helpNeeded: helpNeeded,
         status: status,
         helperName: helperName,
         estimatedMinutes: estimatedMinutes,
         sosTriggered: sosTriggered,
         sosNote: sosNote,
         createdAt: createdAt,
         acceptedAt: acceptedAt,
         reachedAt: reachedAt,
         inQueueAt: inQueueAt,
         withDoctorAt: withDoctorAt,
         doneAt: doneAt,
         cancelledAt: cancelledAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [HelperJob]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HelperJob copyWith({
    int? id,
    _igbgqk6q.ServiceCategory? category,
    _iidvlm3h.BookingUrgency? urgency,
    String? hospital,
    DateTime? visitAt,
    String? helpNeeded,
    _ilk1qg37.BookingStatus? status,
    Object? helperName = _Undefined,
    Object? estimatedMinutes = _Undefined,
    bool? sosTriggered,
    Object? sosNote = _Undefined,
    DateTime? createdAt,
    DateTime? acceptedAt = const _isc.$UndefinedDateTime(),
    DateTime? reachedAt = const _isc.$UndefinedDateTime(),
    DateTime? inQueueAt = const _isc.$UndefinedDateTime(),
    DateTime? withDoctorAt = const _isc.$UndefinedDateTime(),
    DateTime? doneAt = const _isc.$UndefinedDateTime(),
    DateTime? cancelledAt = const _isc.$UndefinedDateTime(),
    DateTime? updatedAt,
  }) {
    return HelperJob(
      id: id ?? this.id,
      category: category ?? this.category,
      urgency: urgency ?? this.urgency,
      hospital: hospital ?? this.hospital,
      visitAt: visitAt ?? this.visitAt,
      helpNeeded: helpNeeded ?? this.helpNeeded,
      status: status ?? this.status,
      helperName: helperName is String? ? helperName : this.helperName,
      estimatedMinutes: estimatedMinutes is int?
          ? estimatedMinutes
          : this.estimatedMinutes,
      sosTriggered: sosTriggered ?? this.sosTriggered,
      sosNote: sosNote is String? ? sosNote : this.sosNote,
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
      cancelledAt: cancelledAt is _isc.UndefinedSentinel
          ? this.cancelledAt
          : cancelledAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
