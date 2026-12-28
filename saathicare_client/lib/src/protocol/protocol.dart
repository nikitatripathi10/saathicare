/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:saathicare_client/src/protocol/bookings/open_booking.dart'
    as _iyc9i1j8;
import 'package:saathicare_client/src/protocol/bookings/visit_update.dart'
    as _irgfxfef;
import 'package:saathicare_client/src/protocol/companions/companion.dart'
    as _iyugfqi2;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'admin/admin_booking_summary.dart' as _ifbpjzdn;
import 'admin/admin_overview.dart' as _ihz32ruq;
import 'admin/category_stat.dart' as _iuw87d7r;
import 'bookings/booking.dart' as _ir9ahijp;
import 'bookings/booking_exception.dart' as _i04ycifv;
import 'bookings/booking_status.dart' as _iqmkyysz;
import 'bookings/booking_urgency.dart' as _ikvsyqqh;
import 'bookings/create_booking_request.dart' as _ii77vcxt;
import 'bookings/helper_job.dart' as _i9hmkiwb;
import 'bookings/open_booking.dart' as _ia71g0k2;
import 'bookings/service_category.dart' as _ioiucgu9;
import 'bookings/visit_update.dart' as _iqm6z256;
import 'companions/companion.dart' as _iz3azoxf;
import 'greetings/greeting.dart' as _izw8z7ou;
export 'admin/admin_booking_summary.dart';
export 'admin/admin_overview.dart';
export 'admin/category_stat.dart';
export 'bookings/booking.dart';
export 'bookings/booking_exception.dart';
export 'bookings/booking_status.dart';
export 'bookings/booking_urgency.dart';
export 'bookings/create_booking_request.dart';
export 'bookings/helper_job.dart';
export 'bookings/open_booking.dart';
export 'bookings/service_category.dart';
export 'bookings/visit_update.dart';
export 'companions/companion.dart';
export 'greetings/greeting.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ifbpjzdn.AdminBookingSummary>,
          _isc.getType<_ihz32ruq.AdminOverview>,
          _isc.getType<_iuw87d7r.CategoryStat>,
          _isc.getType<_ir9ahijp.Booking>,
          _isc.getType<_i04ycifv.BookingException>,
          _isc.getType<_iqmkyysz.BookingStatus>,
          _isc.getType<_ikvsyqqh.BookingUrgency>,
          _isc.getType<_ii77vcxt.CreateBookingRequest>,
          _isc.getType<_i9hmkiwb.HelperJob>,
          _isc.getType<_ia71g0k2.OpenBooking>,
          _isc.getType<_ioiucgu9.ServiceCategory>,
          _isc.getType<_iqm6z256.VisitUpdate>,
          _isc.getType<_iz3azoxf.Companion>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_ifbpjzdn.AdminBookingSummary?>,
          _isc.getType<_ihz32ruq.AdminOverview?>,
          _isc.getType<_iuw87d7r.CategoryStat?>,
          _isc.getType<_ir9ahijp.Booking?>,
          _isc.getType<_i04ycifv.BookingException?>,
          _isc.getType<_iqmkyysz.BookingStatus?>,
          _isc.getType<_ikvsyqqh.BookingUrgency?>,
          _isc.getType<_ii77vcxt.CreateBookingRequest?>,
          _isc.getType<_i9hmkiwb.HelperJob?>,
          _isc.getType<_ia71g0k2.OpenBooking?>,
          _isc.getType<_ioiucgu9.ServiceCategory?>,
          _isc.getType<_iqm6z256.VisitUpdate?>,
          _isc.getType<_iz3azoxf.Companion?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<List<_iuw87d7r.CategoryStat>>,
          _isc.getType<List<_ifbpjzdn.AdminBookingSummary>>,
          _isc.getType<List<_iyc9i1j8.OpenBooking>>,
          _isc.getType<List<_irgfxfef.VisitUpdate>>,
          _isc.getType<List<_iyugfqi2.Companion>>,
        ],
        modules: const [],
        classNames: const [
          'AdminBookingSummary',
          'AdminOverview',
          'CategoryStat',
          'Booking',
          'BookingException',
          'BookingStatus',
          'BookingUrgency',
          'CreateBookingRequest',
          'HelperJob',
          'OpenBooking',
          'ServiceCategory',
          'VisitUpdate',
          'Companion',
          'Greeting',
          'List<VisitUpdate>',
          'List<OpenBooking>',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ifbpjzdn.AdminBookingSummary) {
      return _ifbpjzdn.AdminBookingSummary.fromJson(data) as T;
    }
    if (t == _ihz32ruq.AdminOverview) {
      return _ihz32ruq.AdminOverview.fromJson(data) as T;
    }
    if (t == _iuw87d7r.CategoryStat) {
      return _iuw87d7r.CategoryStat.fromJson(data) as T;
    }
    if (t == _ir9ahijp.Booking) {
      return _ir9ahijp.Booking.fromJson(data) as T;
    }
    if (t == _i04ycifv.BookingException) {
      return _i04ycifv.BookingException.fromJson(data) as T;
    }
    if (t == _iqmkyysz.BookingStatus) {
      return _iqmkyysz.BookingStatus.fromJson(data) as T;
    }
    if (t == _ikvsyqqh.BookingUrgency) {
      return _ikvsyqqh.BookingUrgency.fromJson(data) as T;
    }
    if (t == _ii77vcxt.CreateBookingRequest) {
      return _ii77vcxt.CreateBookingRequest.fromJson(data) as T;
    }
    if (t == _i9hmkiwb.HelperJob) {
      return _i9hmkiwb.HelperJob.fromJson(data) as T;
    }
    if (t == _ia71g0k2.OpenBooking) {
      return _ia71g0k2.OpenBooking.fromJson(data) as T;
    }
    if (t == _ioiucgu9.ServiceCategory) {
      return _ioiucgu9.ServiceCategory.fromJson(data) as T;
    }
    if (t == _iqm6z256.VisitUpdate) {
      return _iqm6z256.VisitUpdate.fromJson(data) as T;
    }
    if (t == _iz3azoxf.Companion) {
      return _iz3azoxf.Companion.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _isc.getType<_ifbpjzdn.AdminBookingSummary?>()) {
      return (data != null
              ? _ifbpjzdn.AdminBookingSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ihz32ruq.AdminOverview?>()) {
      return (data != null ? _ihz32ruq.AdminOverview.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iuw87d7r.CategoryStat?>()) {
      return (data != null ? _iuw87d7r.CategoryStat.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir9ahijp.Booking?>()) {
      return (data != null ? _ir9ahijp.Booking.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i04ycifv.BookingException?>()) {
      return (data != null ? _i04ycifv.BookingException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iqmkyysz.BookingStatus?>()) {
      return (data != null ? _iqmkyysz.BookingStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ikvsyqqh.BookingUrgency?>()) {
      return (data != null ? _ikvsyqqh.BookingUrgency.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ii77vcxt.CreateBookingRequest?>()) {
      return (data != null
              ? _ii77vcxt.CreateBookingRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i9hmkiwb.HelperJob?>()) {
      return (data != null ? _i9hmkiwb.HelperJob.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ia71g0k2.OpenBooking?>()) {
      return (data != null ? _ia71g0k2.OpenBooking.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ioiucgu9.ServiceCategory?>()) {
      return (data != null ? _ioiucgu9.ServiceCategory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iqm6z256.VisitUpdate?>()) {
      return (data != null ? _iqm6z256.VisitUpdate.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iz3azoxf.Companion?>()) {
      return (data != null ? _iz3azoxf.Companion.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == List<_iuw87d7r.CategoryStat>) {
      return (data as List)
              .map((e) => deserialize<_iuw87d7r.CategoryStat>(e))
              .toList()
          as T;
    }
    if (t == List<_ifbpjzdn.AdminBookingSummary>) {
      return (data as List)
              .map((e) => deserialize<_ifbpjzdn.AdminBookingSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_iyc9i1j8.OpenBooking>) {
      return (data as List)
              .map((e) => deserialize<_iyc9i1j8.OpenBooking>(e))
              .toList()
          as T;
    }
    if (t == List<_irgfxfef.VisitUpdate>) {
      return (data as List)
              .map((e) => deserialize<_irgfxfef.VisitUpdate>(e))
              .toList()
          as T;
    }
    if (t == List<_iyugfqi2.Companion>) {
      return (data as List)
              .map((e) => deserialize<_iyugfqi2.Companion>(e))
              .toList()
          as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ifbpjzdn.AdminBookingSummary => 'AdminBookingSummary',
      _ihz32ruq.AdminOverview => 'AdminOverview',
      _iuw87d7r.CategoryStat => 'CategoryStat',
      _ir9ahijp.Booking => 'Booking',
      _i04ycifv.BookingException => 'BookingException',
      _iqmkyysz.BookingStatus => 'BookingStatus',
      _ikvsyqqh.BookingUrgency => 'BookingUrgency',
      _ii77vcxt.CreateBookingRequest => 'CreateBookingRequest',
      _i9hmkiwb.HelperJob => 'HelperJob',
      _ia71g0k2.OpenBooking => 'OpenBooking',
      _ioiucgu9.ServiceCategory => 'ServiceCategory',
      _iqm6z256.VisitUpdate => 'VisitUpdate',
      _iz3azoxf.Companion => 'Companion',
      _izw8z7ou.Greeting => 'Greeting',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('saathicare.', '');
    }

    switch (data) {
      case _ifbpjzdn.AdminBookingSummary():
        return 'AdminBookingSummary';
      case _ihz32ruq.AdminOverview():
        return 'AdminOverview';
      case _iuw87d7r.CategoryStat():
        return 'CategoryStat';
      case _ir9ahijp.Booking():
        return 'Booking';
      case _i04ycifv.BookingException():
        return 'BookingException';
      case _iqmkyysz.BookingStatus():
        return 'BookingStatus';
      case _ikvsyqqh.BookingUrgency():
        return 'BookingUrgency';
      case _ii77vcxt.CreateBookingRequest():
        return 'CreateBookingRequest';
      case _i9hmkiwb.HelperJob():
        return 'HelperJob';
      case _ia71g0k2.OpenBooking():
        return 'OpenBooking';
      case _ioiucgu9.ServiceCategory():
        return 'ServiceCategory';
      case _iqm6z256.VisitUpdate():
        return 'VisitUpdate';
      case _iz3azoxf.Companion():
        return 'Companion';
      case _izw8z7ou.Greeting():
        return 'Greeting';
    }
    if (data is List<_irgfxfef.VisitUpdate>) {
      return 'List<VisitUpdate>';
    }
    if (data is List<_iyc9i1j8.OpenBooking>) {
      return 'List<OpenBooking>';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AdminBookingSummary') {
      return deserialize<_ifbpjzdn.AdminBookingSummary>(data['data']);
    }
    if (dataClassName == 'AdminOverview') {
      return deserialize<_ihz32ruq.AdminOverview>(data['data']);
    }
    if (dataClassName == 'CategoryStat') {
      return deserialize<_iuw87d7r.CategoryStat>(data['data']);
    }
    if (dataClassName == 'Booking') {
      return deserialize<_ir9ahijp.Booking>(data['data']);
    }
    if (dataClassName == 'BookingException') {
      return deserialize<_i04ycifv.BookingException>(data['data']);
    }
    if (dataClassName == 'BookingStatus') {
      return deserialize<_iqmkyysz.BookingStatus>(data['data']);
    }
    if (dataClassName == 'BookingUrgency') {
      return deserialize<_ikvsyqqh.BookingUrgency>(data['data']);
    }
    if (dataClassName == 'CreateBookingRequest') {
      return deserialize<_ii77vcxt.CreateBookingRequest>(data['data']);
    }
    if (dataClassName == 'HelperJob') {
      return deserialize<_i9hmkiwb.HelperJob>(data['data']);
    }
    if (dataClassName == 'OpenBooking') {
      return deserialize<_ia71g0k2.OpenBooking>(data['data']);
    }
    if (dataClassName == 'ServiceCategory') {
      return deserialize<_ioiucgu9.ServiceCategory>(data['data']);
    }
    if (dataClassName == 'VisitUpdate') {
      return deserialize<_iqm6z256.VisitUpdate>(data['data']);
    }
    if (dataClassName == 'Companion') {
      return deserialize<_iz3azoxf.Companion>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'List<VisitUpdate>') {
      return deserialize<List<_irgfxfef.VisitUpdate>>(data['data']);
    }
    if (dataClassName == 'List<OpenBooking>') {
      return deserialize<List<_iyc9i1j8.OpenBooking>>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  String getModuleName() => 'saathicare';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
