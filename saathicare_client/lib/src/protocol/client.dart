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
import 'package:http/http.dart' as _i85jenna;
import 'package:saathicare_client/src/protocol/bookings/booking.dart'
    as _iaq2mp4u;
import 'package:saathicare_client/src/protocol/bookings/booking_status.dart'
    as _i0f9i4hg;
import 'package:saathicare_client/src/protocol/bookings/create_booking_request.dart'
    as _ihzjqp0q;
import 'package:saathicare_client/src/protocol/bookings/helper_job.dart'
    as _i3ncuhvl;
import 'package:saathicare_client/src/protocol/bookings/open_booking.dart'
    as _iyc9i1j8;
import 'package:saathicare_client/src/protocol/greetings/greeting.dart'
    as _ix3evrjh;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Public prototype endpoint for SaathiCare hospital companion bookings.
///
/// Safety boundaries enforced here:
/// - No logins, payments, maps, or medical records.
/// - Strict input validation on every write.
/// - Privacy by design: helper-facing methods (`listOpen`, `watchOpenBookings`,
///   `accept`, `advance`, `getHelperJob`) return [OpenBooking] or [HelperJob],
///   which never contain `code`, `patientFirstName`, or `note`.
/// - Atomic compare-and-swap updates prevent double-accepting and status skipping.
/// {@category Endpoint}
class EndpointBooking extends _isc.EndpointRef {
  EndpointBooking(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'booking';

  /// Creates a new hospital companion booking with a unique hard-to-guess code.
  _ida.Future<_iaq2mp4u.Booking> create(
    _ihzjqp0q.CreateBookingRequest request,
  ) => caller.callServerEndpoint<_iaq2mp4u.Booking>(
    'booking',
    'create',
    {'request': request},
  );

  /// Looks up a booking by its secret family tracking code.
  _ida.Future<_iaq2mp4u.Booking> getByCode(String code) =>
      caller.callServerEndpoint<_iaq2mp4u.Booking>(
        'booking',
        'getByCode',
        {'code': code},
      );

  /// Lists open (`requested`) bookings for the Helper Dashboard.
  ///
  /// Returns [OpenBooking] only: hospital, visit time, and help needed.
  /// Never exposes booking codes, patient names, or notes.
  _ida.Future<List<_iyc9i1j8.OpenBooking>> listOpen() =>
      caller.callServerEndpoint<List<_iyc9i1j8.OpenBooking>>(
        'booking',
        'listOpen',
        {},
      );

  /// Reloads an already-accepted visit for the Helper Dashboard without
  /// exposing the booking code, patient name, or note.
  _ida.Future<_i3ncuhvl.HelperJob> getHelperJob(int bookingId) =>
      caller.callServerEndpoint<_i3ncuhvl.HelperJob>(
        'booking',
        'getHelperJob',
        {'bookingId': bookingId},
      );

  /// Atomically accepts an open booking for a helper.
  ///
  /// Uses a conditional `UPDATE ... WHERE id = ? AND status = 'requested'` so
  /// two helpers clicking Accept at the same instant can never double-accept.
  _ida.Future<_i3ncuhvl.HelperJob> accept(
    int bookingId,
    String helperName,
  ) => caller.callServerEndpoint<_i3ncuhvl.HelperJob>(
    'booking',
    'accept',
    {
      'bookingId': bookingId,
      'helperName': helperName,
    },
  );

  /// Advances a booking strictly one step forward:
  /// Accepted -> Reached -> In queue -> With doctor -> Done.
  ///
  /// Rejects skipping steps, moving backwards, or advancing past Done.
  _ida.Future<_i3ncuhvl.HelperJob> advance(
    int bookingId,
    _i0f9i4hg.BookingStatus nextStatus,
  ) => caller.callServerEndpoint<_i3ncuhvl.HelperJob>(
    'booking',
    'advance',
    {
      'bookingId': bookingId,
      'nextStatus': nextStatus,
    },
  );

  /// Live stream for the Family Tracking screen.
  /// Yields the current [Booking] immediately, then pushes every update.
  _ida.Stream<_iaq2mp4u.Booking> watchBooking(String code) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_iaq2mp4u.Booking>,
        _iaq2mp4u.Booking
      >(
        'booking',
        'watchBooking',
        {'code': code},
        {},
      );

  /// Live stream for the Helper Dashboard.
  /// Yields the current privacy-safe open list immediately, then refreshes on
  /// every new request or accept event.
  _ida.Stream<List<_iyc9i1j8.OpenBooking>> watchOpenBookings() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<List<_iyc9i1j8.OpenBooking>>,
        List<_iyc9i1j8.OpenBooking>
      >(
        'booking',
        'watchOpenBookings',
        {},
        {},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_ix3evrjh.Greeting> hello(String name) =>
      caller.callServerEndpoint<_ix3evrjh.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointBooking booking = EndpointBooking(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'booking': booking,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
