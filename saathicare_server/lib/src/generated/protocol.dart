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
import 'package:saathicare_server/src/generated/bookings/open_booking.dart'
    as _irek9wrm;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'bookings/booking.dart' as _ir9ahijp;
import 'bookings/booking_exception.dart' as _i04ycifv;
import 'bookings/booking_status.dart' as _iqmkyysz;
import 'bookings/create_booking_request.dart' as _ii77vcxt;
import 'bookings/helper_job.dart' as _i9hmkiwb;
import 'bookings/open_booking.dart' as _ia71g0k2;
import 'greetings/greeting.dart' as _izw8z7ou;
export 'bookings/booking.dart';
export 'bookings/booking_exception.dart';
export 'bookings/booking_status.dart';
export 'bookings/create_booking_request.dart';
export 'bookings/helper_job.dart';
export 'bookings/open_booking.dart';
export 'greetings/greeting.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ir9ahijp.Booking>,
          _is.getType<_i04ycifv.BookingException>,
          _is.getType<_iqmkyysz.BookingStatus>,
          _is.getType<_ii77vcxt.CreateBookingRequest>,
          _is.getType<_i9hmkiwb.HelperJob>,
          _is.getType<_ia71g0k2.OpenBooking>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_ir9ahijp.Booking?>,
          _is.getType<_i04ycifv.BookingException?>,
          _is.getType<_iqmkyysz.BookingStatus?>,
          _is.getType<_ii77vcxt.CreateBookingRequest?>,
          _is.getType<_i9hmkiwb.HelperJob?>,
          _is.getType<_ia71g0k2.OpenBooking?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<List<_irek9wrm.OpenBooking>>,
        ],
        modules: const [_isp.Protocol.new],
        classNames: const [
          'Booking',
          'BookingException',
          'BookingStatus',
          'CreateBookingRequest',
          'HelperJob',
          'OpenBooking',
          'Greeting',
          'List<OpenBooking>',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'booking',
      dartName: 'Booking',
      schema: 'public',
      module: 'saathicare',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'patientFirstName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'hospital',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'visitAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'helpNeeded',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'note',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'helperName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:BookingStatus',
          columnDefault: '\'requested\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'acceptedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'reachedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'inQueueAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'withDoctorAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'doneAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'booking__code__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'booking_status_visit_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'visitAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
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
    if (t == _ii77vcxt.CreateBookingRequest) {
      return _ii77vcxt.CreateBookingRequest.fromJson(data) as T;
    }
    if (t == _i9hmkiwb.HelperJob) {
      return _i9hmkiwb.HelperJob.fromJson(data) as T;
    }
    if (t == _ia71g0k2.OpenBooking) {
      return _ia71g0k2.OpenBooking.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _is.getType<_ir9ahijp.Booking?>()) {
      return (data != null ? _ir9ahijp.Booking.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i04ycifv.BookingException?>()) {
      return (data != null ? _i04ycifv.BookingException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iqmkyysz.BookingStatus?>()) {
      return (data != null ? _iqmkyysz.BookingStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ii77vcxt.CreateBookingRequest?>()) {
      return (data != null
              ? _ii77vcxt.CreateBookingRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i9hmkiwb.HelperJob?>()) {
      return (data != null ? _i9hmkiwb.HelperJob.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ia71g0k2.OpenBooking?>()) {
      return (data != null ? _ia71g0k2.OpenBooking.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == List<_irek9wrm.OpenBooking>) {
      return (data as List)
              .map((e) => deserialize<_irek9wrm.OpenBooking>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ir9ahijp.Booking => 'Booking',
      _i04ycifv.BookingException => 'BookingException',
      _iqmkyysz.BookingStatus => 'BookingStatus',
      _ii77vcxt.CreateBookingRequest => 'CreateBookingRequest',
      _i9hmkiwb.HelperJob => 'HelperJob',
      _ia71g0k2.OpenBooking => 'OpenBooking',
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
      case _ir9ahijp.Booking():
        return 'Booking';
      case _i04ycifv.BookingException():
        return 'BookingException';
      case _iqmkyysz.BookingStatus():
        return 'BookingStatus';
      case _ii77vcxt.CreateBookingRequest():
        return 'CreateBookingRequest';
      case _i9hmkiwb.HelperJob():
        return 'HelperJob';
      case _ia71g0k2.OpenBooking():
        return 'OpenBooking';
      case _izw8z7ou.Greeting():
        return 'Greeting';
    }
    if (data is List<_irek9wrm.OpenBooking>) {
      return 'List<OpenBooking>';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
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
    if (dataClassName == 'CreateBookingRequest') {
      return deserialize<_ii77vcxt.CreateBookingRequest>(data['data']);
    }
    if (dataClassName == 'HelperJob') {
      return deserialize<_i9hmkiwb.HelperJob>(data['data']);
    }
    if (dataClassName == 'OpenBooking') {
      return deserialize<_ia71g0k2.OpenBooking>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    if (dataClassName == 'List<OpenBooking>') {
      return deserialize<List<_irek9wrm.OpenBooking>>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ir9ahijp.Booking:
        return _ir9ahijp.Booking.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
    try {
      return _isp.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
