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
import 'package:saathicare_client/src/protocol/admin/admin_booking_summary.dart'
    as _i9surmkq;
import 'package:saathicare_client/src/protocol/admin/admin_overview.dart'
    as _iuf5m8yz;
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
import 'package:saathicare_client/src/protocol/bookings/service_category.dart'
    as _ithirqil;
import 'package:saathicare_client/src/protocol/bookings/visit_update.dart'
    as _irgfxfef;
import 'package:saathicare_client/src/protocol/companions/companion.dart'
    as _iyugfqi2;
import 'package:saathicare_client/src/protocol/greetings/greeting.dart'
    as _ix3evrjh;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Operations Admin Console endpoint providing live KPIs, category analytics,
/// SOS monitoring, and safe operational controls across SaathiCare.
/// {@category Endpoint}
class EndpointAdmin extends _isc.EndpointRef {
  EndpointAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'admin';

  /// Computes a live operational snapshot across bookings and companions.
  _ida.Future<_iuf5m8yz.AdminOverview> getOverview() =>
      caller.callServerEndpoint<_iuf5m8yz.AdminOverview>(
        'admin',
        'getOverview',
        {},
      );

  /// Cancels an open or active visit from Operations.
  _ida.Future<_i9surmkq.AdminBookingSummary> cancelBooking(
    int bookingId,
    String? reason,
  ) => caller.callServerEndpoint<_i9surmkq.AdminBookingSummary>(
    'admin',
    'cancelBooking',
    {
      'bookingId': bookingId,
      'reason': reason,
    },
  );

  /// Streams refreshed [AdminOverview] snapshots live whenever state changes.
  _ida.Stream<_iuf5m8yz.AdminOverview> watchOverview() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_iuf5m8yz.AdminOverview>,
        _iuf5m8yz.AdminOverview
      >(
        'admin',
        'watchOverview',
        {},
        {},
      );
}

/// Core endpoint for SaathiCare multi-category companion bookings.
///
/// Safety and reliability guarantees:
/// - Strict input validation on every write.
/// - Privacy by design: companion-facing methods return [OpenBooking] or
///   [HelperJob], which never contain `code`, `patientFirstName`, or `note`.
/// - Atomic compare-and-swap updates prevent double-accepting, invalid skips,
///   and cancelling after acceptance.
/// - Multi-channel real-time updates via Serverpod `MessageCentral`.
/// {@category Endpoint}
class EndpointBooking extends _isc.EndpointRef {
  EndpointBooking(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'booking';

  /// Creates a new companion booking with a unique hard-to-guess code.
  _ida.Future<_iaq2mp4u.Booking> create(
    _ihzjqp0q.CreateBookingRequest request,
  ) => caller.callServerEndpoint<_iaq2mp4u.Booking>(
    'booking',
    'create',
    {'request': request},
  );

  /// Looks up a booking by its private family tracking code.
  _ida.Future<_iaq2mp4u.Booking> getByCode(String code) =>
      caller.callServerEndpoint<_iaq2mp4u.Booking>(
        'booking',
        'getByCode',
        {'code': code},
      );

  /// Lists all open (`requested`) bookings for the Companion Dashboard.
  ///
  /// Returns [OpenBooking] only: id, category, urgency, location, time, help needed, status.
  /// Never exposes booking codes, names, or private notes.
  _ida.Future<List<_iyc9i1j8.OpenBooking>> listOpen() =>
      caller.callServerEndpoint<List<_iyc9i1j8.OpenBooking>>(
        'booking',
        'listOpen',
        {},
      );

  /// Lists open (`requested`) bookings optionally filtered by [ServiceCategory].
  /// Priority bookings are sorted first, then by soonest visit time.
  _ida.Future<List<_iyc9i1j8.OpenBooking>> listOpenByCategory(
    _ithirqil.ServiceCategory? category,
  ) => caller.callServerEndpoint<List<_iyc9i1j8.OpenBooking>>(
    'booking',
    'listOpenByCategory',
    {'category': category},
  );

  /// Reloads an already-accepted visit for the Companion Dashboard without
  /// exposing the booking code, care recipient name, or private note.
  _ida.Future<_i3ncuhvl.HelperJob> getHelperJob(int bookingId) =>
      caller.callServerEndpoint<_i3ncuhvl.HelperJob>(
        'booking',
        'getHelperJob',
        {'bookingId': bookingId},
      );

  /// Atomically accepts an open booking for a companion.
  /// Blocks double-accepting across concurrent requests.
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
  /// Rejects skipping steps, moving backwards, or advancing cancelled/done visits.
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

  /// Updates the live ETA shared by the companion.
  _ida.Future<_i3ncuhvl.HelperJob> setEta(
    int bookingId,
    int estimatedMinutes,
  ) => caller.callServerEndpoint<_i3ncuhvl.HelperJob>(
    'booking',
    'setEta',
    {
      'bookingId': bookingId,
      'estimatedMinutes': estimatedMinutes,
    },
  );

  /// Adds a live note from the companion to the Care Log.
  _ida.Future<_irgfxfef.VisitUpdate> addCompanionUpdate(
    int bookingId,
    String helperName,
    String message,
  ) => caller.callServerEndpoint<_irgfxfef.VisitUpdate>(
    'booking',
    'addCompanionUpdate',
    {
      'bookingId': bookingId,
      'helperName': helperName,
      'message': message,
    },
  );

  /// Adds a live check-in note from the family (via private booking code).
  _ida.Future<_irgfxfef.VisitUpdate> addFamilyMessage(
    String code,
    String message,
  ) => caller.callServerEndpoint<_irgfxfef.VisitUpdate>(
    'booking',
    'addFamilyMessage',
    {
      'code': code,
      'message': message,
    },
  );

  /// Returns chronological Care Log messages for a family tracking code.
  _ida.Future<List<_irgfxfef.VisitUpdate>> listVisitUpdates(String code) =>
      caller.callServerEndpoint<List<_irgfxfef.VisitUpdate>>(
        'booking',
        'listVisitUpdates',
        {'code': code},
      );

  /// Returns chronological Care Log messages for an accepted companion visit.
  _ida.Future<List<_irgfxfef.VisitUpdate>> listHelperUpdates(int bookingId) =>
      caller.callServerEndpoint<List<_irgfxfef.VisitUpdate>>(
        'booking',
        'listHelperUpdates',
        {'bookingId': bookingId},
      );

  /// Allows a family to cancel a booking before it is completed.
  _ida.Future<_iaq2mp4u.Booking> cancelByCode(
    String code,
    String? reason,
  ) => caller.callServerEndpoint<_iaq2mp4u.Booking>(
    'booking',
    'cancelByCode',
    {
      'code': code,
      'reason': reason,
    },
  );

  /// Raises an urgent SOS attention flag on an active visit.
  _ida.Future<_iaq2mp4u.Booking> triggerSos(
    String code,
    String? note,
  ) => caller.callServerEndpoint<_iaq2mp4u.Booking>(
    'booking',
    'triggerSos',
    {
      'code': code,
      'note': note,
    },
  );

  /// Marks an active SOS alert as resolved from Operations.
  _ida.Future<_i9surmkq.AdminBookingSummary> resolveSos(int bookingId) =>
      caller.callServerEndpoint<_i9surmkq.AdminBookingSummary>(
        'booking',
        'resolveSos',
        {'bookingId': bookingId},
      );

  /// Submits a 1-5 star family rating and optional review after a visit completes.
  _ida.Future<_iaq2mp4u.Booking> rateVisit(
    String code,
    int rating,
    String? comment,
  ) => caller.callServerEndpoint<_iaq2mp4u.Booking>(
    'booking',
    'rateVisit',
    {
      'code': code,
      'rating': rating,
      'comment': comment,
    },
  );

  /// Live stream for the Family Tracking screen.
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

  /// Live stream of Care Log updates for a family tracking code.
  _ida.Stream<List<_irgfxfef.VisitUpdate>> watchVisitUpdates(String code) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<List<_irgfxfef.VisitUpdate>>,
        List<_irgfxfef.VisitUpdate>
      >(
        'booking',
        'watchVisitUpdates',
        {'code': code},
        {},
      );

  /// Live stream for the Companion Dashboard open requests feed.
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

/// Endpoint managing the SaathiCare Companion Care Network and Admin approvals.
/// {@category Endpoint}
class EndpointCompanion extends _isc.EndpointRef {
  EndpointCompanion(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'companion';

  /// Returns all verified, active companions for public browsing.
  _ida.Future<List<_iyugfqi2.Companion>> listVerified() =>
      caller.callServerEndpoint<List<_iyugfqi2.Companion>>(
        'companion',
        'listVerified',
        {},
      );

  /// Returns all registered companions (verified & pending) for the Admin Console.
  _ida.Future<List<_iyugfqi2.Companion>> listAll() =>
      caller.callServerEndpoint<List<_iyugfqi2.Companion>>(
        'companion',
        'listAll',
        {},
      );

  /// Registers a new companion applicant. Starts pending Admin approval (`verified: false`).
  _ida.Future<_iyugfqi2.Companion> register(
    String name,
    String city,
    _ithirqil.ServiceCategory specialty,
    String languages,
    String bio,
  ) => caller.callServerEndpoint<_iyugfqi2.Companion>(
    'companion',
    'register',
    {
      'name': name,
      'city': city,
      'specialty': specialty,
      'languages': languages,
      'bio': bio,
    },
  );

  /// Approves or revokes verification for a companion from the Admin Console.
  _ida.Future<_iyugfqi2.Companion> setVerified(
    int companionId,
    bool verified,
  ) => caller.callServerEndpoint<_iyugfqi2.Companion>(
    'companion',
    'setVerified',
    {
      'companionId': companionId,
      'verified': verified,
    },
  );

  /// Toggles active availability status for a companion.
  _ida.Future<_iyugfqi2.Companion> setActive(
    int companionId,
    bool active,
  ) => caller.callServerEndpoint<_iyugfqi2.Companion>(
    'companion',
    'setActive',
    {
      'companionId': companionId,
      'active': active,
    },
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

  late final EndpointAdmin admin = EndpointAdmin(this);

  late final EndpointBooking booking = EndpointBooking(this);

  late final EndpointCompanion companion = EndpointCompanion(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'admin': admin,
    'booking': booking,
    'companion': companion,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
