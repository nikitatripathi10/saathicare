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
import 'package:serverpod/serverpod.dart' as _is;
import '../bookings/booking_status.dart' as _ilk1qg37;

/// Privacy-safe projection returned to a helper after accepting or advancing a visit.
/// Intentionally omits booking code, patient first name, and note.
abstract class HelperJob
    implements _is.SerializableModel, _is.ProtocolSerialization {
  HelperJob._({
    required this.id,
    required this.hospital,
    required this.visitAt,
    required this.helpNeeded,
    required this.status,
    this.helperName,
    required this.createdAt,
    this.acceptedAt,
    this.reachedAt,
    this.inQueueAt,
    this.withDoctorAt,
    this.doneAt,
    required this.updatedAt,
  });

  factory HelperJob({
    required int id,
    required String hospital,
    required DateTime visitAt,
    required String helpNeeded,
    required _ilk1qg37.BookingStatus status,
    String? helperName,
    required DateTime createdAt,
    DateTime? acceptedAt,
    DateTime? reachedAt,
    DateTime? inQueueAt,
    DateTime? withDoctorAt,
    DateTime? doneAt,
    required DateTime updatedAt,
  }) = _HelperJobImpl;

  factory HelperJob.fromJson(Map<String, dynamic> jsonSerialization) {
    return HelperJob(
      id: jsonSerialization['id'] as int,
      hospital: jsonSerialization['hospital'] as String,
      visitAt: _is.DateTimeJsonExtension.fromJson(jsonSerialization['visitAt']),
      helpNeeded: jsonSerialization['helpNeeded'] as String,
      status: _ilk1qg37.BookingStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      helperName: jsonSerialization['helperName'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      acceptedAt: jsonSerialization['acceptedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['acceptedAt']),
      reachedAt: jsonSerialization['reachedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['reachedAt']),
      inQueueAt: jsonSerialization['inQueueAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['inQueueAt']),
      withDoctorAt: jsonSerialization['withDoctorAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['withDoctorAt'],
            ),
      doneAt: jsonSerialization['doneAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['doneAt']),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  int id;

  String hospital;

  DateTime visitAt;

  String helpNeeded;

  _ilk1qg37.BookingStatus status;

  String? helperName;

  DateTime createdAt;

  DateTime? acceptedAt;

  DateTime? reachedAt;

  DateTime? inQueueAt;

  DateTime? withDoctorAt;

  DateTime? doneAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [HelperJob]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  HelperJob copyWith({
    int? id,
    String? hospital,
    DateTime? visitAt,
    String? helpNeeded,
    _ilk1qg37.BookingStatus? status,
    String? helperName,
    DateTime? createdAt,
    DateTime? acceptedAt = const _is.$UndefinedDateTime(),
    DateTime? reachedAt = const _is.$UndefinedDateTime(),
    DateTime? inQueueAt = const _is.$UndefinedDateTime(),
    DateTime? withDoctorAt = const _is.$UndefinedDateTime(),
    DateTime? doneAt = const _is.$UndefinedDateTime(),
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HelperJob',
      'id': id,
      'hospital': hospital,
      'visitAt': visitAt.toJson(),
      'helpNeeded': helpNeeded,
      'status': status.toJson(),
      if (helperName != null) 'helperName': helperName,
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
      '__className__': 'HelperJob',
      'id': id,
      'hospital': hospital,
      'visitAt': visitAt.toJson(),
      'helpNeeded': helpNeeded,
      'status': status.toJson(),
      if (helperName != null) 'helperName': helperName,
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
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HelperJobImpl extends HelperJob {
  _HelperJobImpl({
    required int id,
    required String hospital,
    required DateTime visitAt,
    required String helpNeeded,
    required _ilk1qg37.BookingStatus status,
    String? helperName,
    required DateTime createdAt,
    DateTime? acceptedAt,
    DateTime? reachedAt,
    DateTime? inQueueAt,
    DateTime? withDoctorAt,
    DateTime? doneAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         hospital: hospital,
         visitAt: visitAt,
         helpNeeded: helpNeeded,
         status: status,
         helperName: helperName,
         createdAt: createdAt,
         acceptedAt: acceptedAt,
         reachedAt: reachedAt,
         inQueueAt: inQueueAt,
         withDoctorAt: withDoctorAt,
         doneAt: doneAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [HelperJob]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  HelperJob copyWith({
    int? id,
    String? hospital,
    DateTime? visitAt,
    String? helpNeeded,
    _ilk1qg37.BookingStatus? status,
    Object? helperName = _Undefined,
    DateTime? createdAt,
    DateTime? acceptedAt = const _is.$UndefinedDateTime(),
    DateTime? reachedAt = const _is.$UndefinedDateTime(),
    DateTime? inQueueAt = const _is.$UndefinedDateTime(),
    DateTime? withDoctorAt = const _is.$UndefinedDateTime(),
    DateTime? doneAt = const _is.$UndefinedDateTime(),
    DateTime? updatedAt,
  }) {
    return HelperJob(
      id: id ?? this.id,
      hospital: hospital ?? this.hospital,
      visitAt: visitAt ?? this.visitAt,
      helpNeeded: helpNeeded ?? this.helpNeeded,
      status: status ?? this.status,
      helperName: helperName is String? ? helperName : this.helperName,
      createdAt: createdAt ?? this.createdAt,
      acceptedAt: acceptedAt is _is.UndefinedSentinel
          ? this.acceptedAt
          : acceptedAt,
      reachedAt: reachedAt is _is.UndefinedSentinel
          ? this.reachedAt
          : reachedAt,
      inQueueAt: inQueueAt is _is.UndefinedSentinel
          ? this.inQueueAt
          : inQueueAt,
      withDoctorAt: withDoctorAt is _is.UndefinedSentinel
          ? this.withDoctorAt
          : withDoctorAt,
      doneAt: doneAt is _is.UndefinedSentinel ? this.doneAt : doneAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
