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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;
import '../bookings/booking_status.dart' as _ilk1qg37;
import '../bookings/booking_urgency.dart' as _iidvlm3h;
import '../bookings/service_category.dart' as _igbgqk6q;

/// A full SaathiCare companion booking record stored in PostgreSQL.
/// Only returned to the family (via create, getByCode, watchBooking).
/// Never returned directly by companion-facing endpoints.
abstract class Booking
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      visitAt: _is.DateTimeJsonExtension.fromJson(jsonSerialization['visitAt']),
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
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['ratedAt']),
      cancelledAt: jsonSerialization['cancelledAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['cancelledAt'],
            ),
      cancelReason: jsonSerialization['cancelReason'] as String?,
      sosTriggered: jsonSerialization['sosTriggered'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['sosTriggered']),
      sosNote: jsonSerialization['sosNote'] as String?,
      sosTriggeredAt: jsonSerialization['sosTriggeredAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['sosTriggeredAt'],
            ),
      sosResolvedAt: jsonSerialization['sosResolvedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['sosResolvedAt'],
            ),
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

  static final t = BookingTable();

  static const db = BookingRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Booking]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
    DateTime? ratedAt = const _is.$UndefinedDateTime(),
    DateTime? cancelledAt = const _is.$UndefinedDateTime(),
    String? cancelReason,
    bool? sosTriggered,
    String? sosNote,
    DateTime? sosTriggeredAt = const _is.$UndefinedDateTime(),
    DateTime? sosResolvedAt = const _is.$UndefinedDateTime(),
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

  static BookingInclude include() {
    return BookingInclude._();
  }

  static BookingIncludeList includeList({
    _is.WhereExpressionBuilder<BookingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BookingTable>? orderBy,
    _is.OrderByListBuilder<BookingTable>? orderByList,
    BookingInclude? include,
  }) {
    return BookingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Booking.t),
      orderByList: orderByList?.call(Booking.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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
    DateTime? ratedAt = const _is.$UndefinedDateTime(),
    DateTime? cancelledAt = const _is.$UndefinedDateTime(),
    Object? cancelReason = _Undefined,
    bool? sosTriggered,
    Object? sosNote = _Undefined,
    DateTime? sosTriggeredAt = const _is.$UndefinedDateTime(),
    DateTime? sosResolvedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? acceptedAt = const _is.$UndefinedDateTime(),
    DateTime? reachedAt = const _is.$UndefinedDateTime(),
    DateTime? inQueueAt = const _is.$UndefinedDateTime(),
    DateTime? withDoctorAt = const _is.$UndefinedDateTime(),
    DateTime? doneAt = const _is.$UndefinedDateTime(),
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
      ratedAt: ratedAt is _is.UndefinedSentinel ? this.ratedAt : ratedAt,
      cancelledAt: cancelledAt is _is.UndefinedSentinel
          ? this.cancelledAt
          : cancelledAt,
      cancelReason: cancelReason is String? ? cancelReason : this.cancelReason,
      sosTriggered: sosTriggered ?? this.sosTriggered,
      sosNote: sosNote is String? ? sosNote : this.sosNote,
      sosTriggeredAt: sosTriggeredAt is _is.UndefinedSentinel
          ? this.sosTriggeredAt
          : sosTriggeredAt,
      sosResolvedAt: sosResolvedAt is _is.UndefinedSentinel
          ? this.sosResolvedAt
          : sosResolvedAt,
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

class BookingUpdateTable extends _is.UpdateTable<BookingTable> {
  BookingUpdateTable(super.table);

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<String, String> patientFirstName(String value) =>
      _is.ColumnValue(
        table.patientFirstName,
        value,
      );

  _is.ColumnValue<_igbgqk6q.ServiceCategory, _igbgqk6q.ServiceCategory>
  category(_igbgqk6q.ServiceCategory value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<_iidvlm3h.BookingUrgency, _iidvlm3h.BookingUrgency> urgency(
    _iidvlm3h.BookingUrgency value,
  ) => _is.ColumnValue(
    table.urgency,
    value,
  );

  _is.ColumnValue<String, String> hospital(String value) => _is.ColumnValue(
    table.hospital,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> visitAt(DateTime value) =>
      _is.ColumnValue(
        table.visitAt,
        value,
      );

  _is.ColumnValue<String, String> helpNeeded(String value) => _is.ColumnValue(
    table.helpNeeded,
    value,
  );

  _is.ColumnValue<String, String> note(String? value) => _is.ColumnValue(
    table.note,
    value,
  );

  _is.ColumnValue<String, String> helperName(String? value) => _is.ColumnValue(
    table.helperName,
    value,
  );

  _is.ColumnValue<int, int> estimatedMinutes(int? value) => _is.ColumnValue(
    table.estimatedMinutes,
    value,
  );

  _is.ColumnValue<_ilk1qg37.BookingStatus, _ilk1qg37.BookingStatus> status(
    _ilk1qg37.BookingStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> rating(int? value) => _is.ColumnValue(
    table.rating,
    value,
  );

  _is.ColumnValue<String, String> reviewComment(String? value) =>
      _is.ColumnValue(
        table.reviewComment,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> ratedAt(DateTime? value) =>
      _is.ColumnValue(
        table.ratedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> cancelledAt(DateTime? value) =>
      _is.ColumnValue(
        table.cancelledAt,
        value,
      );

  _is.ColumnValue<String, String> cancelReason(String? value) =>
      _is.ColumnValue(
        table.cancelReason,
        value,
      );

  _is.ColumnValue<bool, bool> sosTriggered(bool value) => _is.ColumnValue(
    table.sosTriggered,
    value,
  );

  _is.ColumnValue<String, String> sosNote(String? value) => _is.ColumnValue(
    table.sosNote,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> sosTriggeredAt(DateTime? value) =>
      _is.ColumnValue(
        table.sosTriggeredAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> sosResolvedAt(DateTime? value) =>
      _is.ColumnValue(
        table.sosResolvedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> acceptedAt(DateTime? value) =>
      _is.ColumnValue(
        table.acceptedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> reachedAt(DateTime? value) =>
      _is.ColumnValue(
        table.reachedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> inQueueAt(DateTime? value) =>
      _is.ColumnValue(
        table.inQueueAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> withDoctorAt(DateTime? value) =>
      _is.ColumnValue(
        table.withDoctorAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> doneAt(DateTime? value) =>
      _is.ColumnValue(
        table.doneAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class BookingTable extends _is.Table<int?> {
  BookingTable({super.tableRelation}) : super(tableName: 'booking') {
    updateTable = BookingUpdateTable(this);
    code = _is.ColumnString(
      'code',
      this,
    );
    patientFirstName = _is.ColumnString(
      'patientFirstName',
      this,
    );
    category = _is.ColumnEnum(
      'category',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    urgency = _is.ColumnEnum(
      'urgency',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    hospital = _is.ColumnString(
      'hospital',
      this,
    );
    visitAt = _is.ColumnDateTime(
      'visitAt',
      this,
    );
    helpNeeded = _is.ColumnString(
      'helpNeeded',
      this,
    );
    note = _is.ColumnString(
      'note',
      this,
    );
    helperName = _is.ColumnString(
      'helperName',
      this,
    );
    estimatedMinutes = _is.ColumnInt(
      'estimatedMinutes',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    rating = _is.ColumnInt(
      'rating',
      this,
    );
    reviewComment = _is.ColumnString(
      'reviewComment',
      this,
    );
    ratedAt = _is.ColumnDateTime(
      'ratedAt',
      this,
    );
    cancelledAt = _is.ColumnDateTime(
      'cancelledAt',
      this,
    );
    cancelReason = _is.ColumnString(
      'cancelReason',
      this,
    );
    sosTriggered = _is.ColumnBool(
      'sosTriggered',
      this,
      hasDefault: true,
    );
    sosNote = _is.ColumnString(
      'sosNote',
      this,
    );
    sosTriggeredAt = _is.ColumnDateTime(
      'sosTriggeredAt',
      this,
    );
    sosResolvedAt = _is.ColumnDateTime(
      'sosResolvedAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    acceptedAt = _is.ColumnDateTime(
      'acceptedAt',
      this,
    );
    reachedAt = _is.ColumnDateTime(
      'reachedAt',
      this,
    );
    inQueueAt = _is.ColumnDateTime(
      'inQueueAt',
      this,
    );
    withDoctorAt = _is.ColumnDateTime(
      'withDoctorAt',
      this,
    );
    doneAt = _is.ColumnDateTime(
      'doneAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final BookingUpdateTable updateTable;

  /// Hard-to-guess unique tracking code shown only to the family (e.g. SC-7K4M-9P2X).
  late final _is.ColumnString code;

  /// Care recipient's first name only.
  late final _is.ColumnString patientFirstName;

  /// Service category (hospital, bank, groceries, travel, techHelp, checkin).
  late final _is.ColumnEnum<_igbgqk6q.ServiceCategory> category;

  /// Urgency level (standard or priority).
  late final _is.ColumnEnum<_iidvlm3h.BookingUrgency> urgency;

  /// Destination or location name (hospital, bank, store, airport, or home area).
  late final _is.ColumnString hospital;

  /// Scheduled date and time for the visit (stored in UTC).
  late final _is.ColumnDateTime visitAt;

  /// Type of assistance requested.
  late final _is.ColumnString helpNeeded;

  /// Optional short note (e.g. meeting gate or landmark).
  late final _is.ColumnString note;

  /// Name of the companion who accepted this booking.
  late final _is.ColumnString helperName;

  /// Optional live ETA in minutes shared by the companion.
  late final _is.ColumnInt estimatedMinutes;

  /// Current lifecycle status.
  late final _is.ColumnEnum<_ilk1qg37.BookingStatus> status;

  /// Optional family rating (1-5) and review after completion.
  late final _is.ColumnInt rating;

  late final _is.ColumnString reviewComment;

  late final _is.ColumnDateTime ratedAt;

  /// Cancellation metadata.
  late final _is.ColumnDateTime cancelledAt;

  late final _is.ColumnString cancelReason;

  /// Emergency SOS alert state.
  late final _is.ColumnBool sosTriggered;

  late final _is.ColumnString sosNote;

  late final _is.ColumnDateTime sosTriggeredAt;

  late final _is.ColumnDateTime sosResolvedAt;

  /// Timestamps recorded for each lifecycle step.
  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime acceptedAt;

  late final _is.ColumnDateTime reachedAt;

  late final _is.ColumnDateTime inQueueAt;

  late final _is.ColumnDateTime withDoctorAt;

  late final _is.ColumnDateTime doneAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    code,
    patientFirstName,
    category,
    urgency,
    hospital,
    visitAt,
    helpNeeded,
    note,
    helperName,
    estimatedMinutes,
    status,
    rating,
    reviewComment,
    ratedAt,
    cancelledAt,
    cancelReason,
    sosTriggered,
    sosNote,
    sosTriggeredAt,
    sosResolvedAt,
    createdAt,
    acceptedAt,
    reachedAt,
    inQueueAt,
    withDoctorAt,
    doneAt,
    updatedAt,
  ];
}

class BookingInclude extends _is.IncludeObject {
  BookingInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Booking.t;
}

class BookingIncludeList extends _is.IncludeList {
  BookingIncludeList._({
    _is.WhereExpressionBuilder<BookingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Booking.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Booking.t;
}

class BookingRepository {
  const BookingRepository._();

  /// Returns a list of [Booking]s matching the given query parameters.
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
  Future<List<Booking>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BookingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BookingTable>? orderBy,
    _is.OrderByListBuilder<BookingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Booking>(
      where: where?.call(Booking.t),
      orderBy: orderBy?.call(Booking.t),
      orderByList: orderByList?.call(Booking.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Booking]s matching the given query parameters every time the
  /// source tables are modified.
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
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `Booking.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<Booking>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BookingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BookingTable>? orderBy,
    _is.OrderByListBuilder<BookingTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Booking>(
      where: where?.call(Booking.t),
      orderBy: orderBy?.call(Booking.t),
      orderByList: orderByList?.call(Booking.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Booking] matching the given query parameters.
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
  Future<Booking?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BookingTable>? where,
    int? offset,
    _is.OrderByBuilder<BookingTable>? orderBy,
    _is.OrderByListBuilder<BookingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Booking>(
      where: where?.call(Booking.t),
      orderBy: orderBy?.call(Booking.t),
      orderByList: orderByList?.call(Booking.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Booking] by its [id] or null if no such row exists.
  Future<Booking?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Booking>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Booking]s in the list and returns the inserted rows.
  ///
  /// The returned [Booking]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Booking>> insert(
    _is.DatabaseSession session,
    List<Booking> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Booking>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Booking] and returns the inserted row.
  ///
  /// The returned [Booking] will have its `id` field set.
  Future<Booking> insertRow(
    _is.DatabaseSession session,
    Booking row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Booking>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Booking]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [Booking]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Booking>> upsert(
    _is.DatabaseSession session,
    List<Booking> rows, {
    required _is.ColumnSelections<BookingTable> conflictColumns,
    _is.ColumnSelections<BookingTable>? updateColumns,
    _is.WhereExpressionBuilder<BookingTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Booking>(
      rows,
      conflictColumns: conflictColumns(Booking.t),
      updateColumns: updateColumns?.call(Booking.t),
      updateWhere: updateWhere?.call(Booking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Booking] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [Booking] will have its `id` field set.
  Future<Booking?> upsertRow(
    _is.DatabaseSession session,
    Booking row, {
    required _is.ColumnSelections<BookingTable> conflictColumns,
    _is.ColumnSelections<BookingTable>? updateColumns,
    _is.WhereExpressionBuilder<BookingTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Booking>(
      row,
      conflictColumns: conflictColumns(Booking.t),
      updateColumns: updateColumns?.call(Booking.t),
      updateWhere: updateWhere?.call(Booking.t),
      transaction: transaction,
    );
  }

  /// Updates all [Booking]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Booking>> update(
    _is.DatabaseSession session,
    List<Booking> rows, {
    _is.ColumnSelections<BookingTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Booking>(
      rows,
      columns: columns?.call(Booking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Booking]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Booking> updateRow(
    _is.DatabaseSession session,
    Booking row, {
    _is.ColumnSelections<BookingTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Booking>(
      row,
      columns: columns?.call(Booking.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Booking] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Booking?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<BookingUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Booking>(
      id,
      columnValues: columnValues(Booking.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Booking]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Booking>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<BookingUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<BookingTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BookingTable>? orderBy,
    _is.OrderByListBuilder<BookingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Booking>(
      columnValues: columnValues(Booking.t.updateTable),
      where: where(Booking.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Booking.t),
      orderByList: orderByList?.call(Booking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Booking]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Booking>> delete(
    _is.DatabaseSession session,
    List<Booking> rows, {
    _is.OrderByBuilder<BookingTable>? orderBy,
    _is.OrderByListBuilder<BookingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Booking>(
      rows,
      orderBy: orderBy?.call(Booking.t),
      orderByList: orderByList?.call(Booking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Booking].
  Future<Booking> deleteRow(
    _is.DatabaseSession session,
    Booking row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Booking>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Booking>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BookingTable> where,
    _is.OrderByBuilder<BookingTable>? orderBy,
    _is.OrderByListBuilder<BookingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Booking>(
      where: where(Booking.t),
      orderBy: orderBy?.call(Booking.t),
      orderByList: orderByList?.call(Booking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BookingTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Booking>(
      where: where?.call(Booking.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Booking] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BookingTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Booking>(
      where: where(Booking.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
