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
import 'package:saathicare_server/src/generated/bookings/booking_status.dart'
    as _i5ue7bp6;
import 'package:saathicare_server/src/generated/bookings/create_booking_request.dart'
    as _ilepmwh3;
import 'package:saathicare_server/src/generated/bookings/service_category.dart'
    as _ir1jdxw7;
import 'package:serverpod/serverpod.dart' as _is;
import '../admin/admin_endpoint.dart' as _ido5l6pj;
import '../bookings/booking_endpoint.dart' as _i7f5j1eo;
import '../companions/companion_endpoint.dart' as _i13ytv0g;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'admin': _ido5l6pj.AdminEndpoint()
        ..initialize(
          server,
          'admin',
          null,
        ),
      'booking': _i7f5j1eo.BookingEndpoint()
        ..initialize(
          server,
          'booking',
          null,
        ),
      'companion': _i13ytv0g.CompanionEndpoint()
        ..initialize(
          server,
          'companion',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['admin'] = _is.EndpointConnector(
      name: 'admin',
      endpoint: endpoints['admin']!,
      methodConnectors: {
        'getOverview': _is.MethodConnector(
          name: 'getOverview',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _ido5l6pj.AdminEndpoint)
                  .getOverview(session),
        ),
        'cancelBooking': _is.MethodConnector(
          name: 'cancelBooking',
          params: {
            'bookingId': _is.ParameterDescription(
              name: 'bookingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _ido5l6pj.AdminEndpoint).cancelBooking(
                    session,
                    params['bookingId'],
                    params['reason'],
                  ),
        ),
        'watchOverview': _is.MethodStreamConnector(
          name: 'watchOverview',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['admin'] as _ido5l6pj.AdminEndpoint)
                  .watchOverview(session),
        ),
      },
    );
    connectors['booking'] = _is.EndpointConnector(
      name: 'booking',
      endpoint: endpoints['booking']!,
      methodConnectors: {
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_ilepmwh3.CreateBookingRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['booking'] as _i7f5j1eo.BookingEndpoint).create(
                    session,
                    params['request'],
                  ),
        ),
        'getByCode': _is.MethodConnector(
          name: 'getByCode',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['booking'] as _i7f5j1eo.BookingEndpoint).getByCode(
                    session,
                    params['code'],
                  ),
        ),
        'listOpen': _is.MethodConnector(
          name: 'listOpen',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['booking'] as _i7f5j1eo.BookingEndpoint)
                  .listOpen(session),
        ),
        'listOpenByCategory': _is.MethodConnector(
          name: 'listOpenByCategory',
          params: {
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_ir1jdxw7.ServiceCategory?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['booking'] as _i7f5j1eo.BookingEndpoint)
                  .listOpenByCategory(
                    session,
                    params['category'],
                  ),
        ),
        'getHelperJob': _is.MethodConnector(
          name: 'getHelperJob',
          params: {
            'bookingId': _is.ParameterDescription(
              name: 'bookingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['booking'] as _i7f5j1eo.BookingEndpoint)
                  .getHelperJob(
                    session,
                    params['bookingId'],
                  ),
        ),
        'accept': _is.MethodConnector(
          name: 'accept',
          params: {
            'bookingId': _is.ParameterDescription(
              name: 'bookingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'helperName': _is.ParameterDescription(
              name: 'helperName',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['booking'] as _i7f5j1eo.BookingEndpoint).accept(
                    session,
                    params['bookingId'],
                    params['helperName'],
                  ),
        ),
        'advance': _is.MethodConnector(
          name: 'advance',
          params: {
            'bookingId': _is.ParameterDescription(
              name: 'bookingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'nextStatus': _is.ParameterDescription(
              name: 'nextStatus',
              type: _is.getType<_i5ue7bp6.BookingStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['booking'] as _i7f5j1eo.BookingEndpoint).advance(
                    session,
                    params['bookingId'],
                    params['nextStatus'],
                  ),
        ),
        'setEta': _is.MethodConnector(
          name: 'setEta',
          params: {
            'bookingId': _is.ParameterDescription(
              name: 'bookingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'estimatedMinutes': _is.ParameterDescription(
              name: 'estimatedMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['booking'] as _i7f5j1eo.BookingEndpoint).setEta(
                    session,
                    params['bookingId'],
                    params['estimatedMinutes'],
                  ),
        ),
        'addCompanionUpdate': _is.MethodConnector(
          name: 'addCompanionUpdate',
          params: {
            'bookingId': _is.ParameterDescription(
              name: 'bookingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'helperName': _is.ParameterDescription(
              name: 'helperName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'message': _is.ParameterDescription(
              name: 'message',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['booking'] as _i7f5j1eo.BookingEndpoint)
                  .addCompanionUpdate(
                    session,
                    params['bookingId'],
                    params['helperName'],
                    params['message'],
                  ),
        ),
        'addFamilyMessage': _is.MethodConnector(
          name: 'addFamilyMessage',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'message': _is.ParameterDescription(
              name: 'message',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['booking'] as _i7f5j1eo.BookingEndpoint)
                  .addFamilyMessage(
                    session,
                    params['code'],
                    params['message'],
                  ),
        ),
        'listVisitUpdates': _is.MethodConnector(
          name: 'listVisitUpdates',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['booking'] as _i7f5j1eo.BookingEndpoint)
                  .listVisitUpdates(
                    session,
                    params['code'],
                  ),
        ),
        'listHelperUpdates': _is.MethodConnector(
          name: 'listHelperUpdates',
          params: {
            'bookingId': _is.ParameterDescription(
              name: 'bookingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['booking'] as _i7f5j1eo.BookingEndpoint)
                  .listHelperUpdates(
                    session,
                    params['bookingId'],
                  ),
        ),
        'cancelByCode': _is.MethodConnector(
          name: 'cancelByCode',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['booking'] as _i7f5j1eo.BookingEndpoint)
                  .cancelByCode(
                    session,
                    params['code'],
                    params['reason'],
                  ),
        ),
        'triggerSos': _is.MethodConnector(
          name: 'triggerSos',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['booking'] as _i7f5j1eo.BookingEndpoint)
                  .triggerSos(
                    session,
                    params['code'],
                    params['note'],
                  ),
        ),
        'resolveSos': _is.MethodConnector(
          name: 'resolveSos',
          params: {
            'bookingId': _is.ParameterDescription(
              name: 'bookingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['booking'] as _i7f5j1eo.BookingEndpoint)
                  .resolveSos(
                    session,
                    params['bookingId'],
                  ),
        ),
        'rateVisit': _is.MethodConnector(
          name: 'rateVisit',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'rating': _is.ParameterDescription(
              name: 'rating',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'comment': _is.ParameterDescription(
              name: 'comment',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['booking'] as _i7f5j1eo.BookingEndpoint).rateVisit(
                    session,
                    params['code'],
                    params['rating'],
                    params['comment'],
                  ),
        ),
        'watchBooking': _is.MethodStreamConnector(
          name: 'watchBooking',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['booking'] as _i7f5j1eo.BookingEndpoint)
                  .watchBooking(
                    session,
                    params['code'],
                  ),
        ),
        'watchVisitUpdates': _is.MethodStreamConnector(
          name: 'watchVisitUpdates',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['booking'] as _i7f5j1eo.BookingEndpoint)
                  .watchVisitUpdates(
                    session,
                    params['code'],
                  ),
        ),
        'watchOpenBookings': _is.MethodStreamConnector(
          name: 'watchOpenBookings',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['booking'] as _i7f5j1eo.BookingEndpoint)
                  .watchOpenBookings(session),
        ),
      },
    );
    connectors['companion'] = _is.EndpointConnector(
      name: 'companion',
      endpoint: endpoints['companion']!,
      methodConnectors: {
        'listVerified': _is.MethodConnector(
          name: 'listVerified',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['companion'] as _i13ytv0g.CompanionEndpoint)
                  .listVerified(session),
        ),
        'listAll': _is.MethodConnector(
          name: 'listAll',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['companion'] as _i13ytv0g.CompanionEndpoint)
                  .listAll(session),
        ),
        'register': _is.MethodConnector(
          name: 'register',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'city': _is.ParameterDescription(
              name: 'city',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'specialty': _is.ParameterDescription(
              name: 'specialty',
              type: _is.getType<_ir1jdxw7.ServiceCategory>(),
              nullable: false,
            ),
            'languages': _is.ParameterDescription(
              name: 'languages',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'bio': _is.ParameterDescription(
              name: 'bio',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['companion'] as _i13ytv0g.CompanionEndpoint)
                  .register(
                    session,
                    params['name'],
                    params['city'],
                    params['specialty'],
                    params['languages'],
                    params['bio'],
                  ),
        ),
        'setVerified': _is.MethodConnector(
          name: 'setVerified',
          params: {
            'companionId': _is.ParameterDescription(
              name: 'companionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'verified': _is.ParameterDescription(
              name: 'verified',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['companion'] as _i13ytv0g.CompanionEndpoint)
                  .setVerified(
                    session,
                    params['companionId'],
                    params['verified'],
                  ),
        ),
        'setActive': _is.MethodConnector(
          name: 'setActive',
          params: {
            'companionId': _is.ParameterDescription(
              name: 'companionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'active': _is.ParameterDescription(
              name: 'active',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['companion'] as _i13ytv0g.CompanionEndpoint)
                  .setActive(
                    session,
                    params['companionId'],
                    params['active'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
