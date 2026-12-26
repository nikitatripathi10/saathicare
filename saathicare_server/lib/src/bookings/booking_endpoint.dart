import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'booking_rules.dart';

/// Public prototype endpoint for SaathiCare hospital companion bookings.
///
/// Safety boundaries enforced here:
/// - No logins, payments, maps, or medical records.
/// - Strict input validation on every write.
/// - Privacy by design: helper-facing methods (`listOpen`, `watchOpenBookings`,
///   `accept`, `advance`, `getHelperJob`) return [OpenBooking] or [HelperJob],
///   which never contain `code`, `patientFirstName`, or `note`.
/// - Atomic compare-and-swap updates prevent double-accepting and status skipping.
class BookingEndpoint extends Endpoint {
  static const String _openBookingsChannel = 'open-bookings';

  static String _bookingChannel(String normalizedCode) =>
      'booking-$normalizedCode';

  /// Creates a new hospital companion booking with a unique hard-to-guess code.
  Future<Booking> create(
    Session session,
    CreateBookingRequest request,
  ) async {
    final clean = validateCreateRequest(request);
    final now = DateTime.now().toUtc();

    for (var attempt = 0; attempt < 5; attempt++) {
      final code = generateBookingCode();
      final existing = await Booking.db.findFirstRow(
        session,
        where: (t) => t.code.equals(code),
      );
      if (existing != null) continue;

      try {
        final created = await Booking.db.insertRow(
          session,
          Booking(
            code: code,
            patientFirstName: clean.patientFirstName,
            hospital: clean.hospital,
            visitAt: clean.visitAt,
            helpNeeded: clean.helpNeeded,
            note: clean.note,
            helperName: null,
            status: BookingStatus.requested,
            createdAt: now,
            acceptedAt: null,
            reachedAt: null,
            inQueueAt: null,
            withDoctorAt: null,
            doneAt: null,
            updatedAt: now,
          ),
        );

        await _notifyOpenBookings(session, created);
        return created;
      } on DatabaseException catch (e) {
        // Retry once more if a concurrent insert picked the exact same code.
        if (attempt < 4 && e.message.toLowerCase().contains('unique')) {
          continue;
        }
        rethrow;
      }
    }

    throw BookingException(
      message: 'Could not generate a unique booking code. Please try again.',
      errorCode: 'code_generation_failed',
    );
  }

  /// Looks up a booking by its secret family tracking code.
  Future<Booking> getByCode(Session session, String code) async {
    final normalized = normalizeBookingCode(code);
    if (normalized.isEmpty) {
      throw BookingException(
        message: 'Please enter a valid booking code.',
        errorCode: 'validation_error',
      );
    }

    final booking = await Booking.db.findFirstRow(
      session,
      where: (t) => t.code.equals(normalized),
    );
    if (booking == null) {
      throw BookingException(
        message: 'No visit found for code "$normalized". Double-check and try again.',
        errorCode: 'not_found',
      );
    }
    return booking;
  }

  /// Lists open (`requested`) bookings for the Helper Dashboard.
  ///
  /// Returns [OpenBooking] only: hospital, visit time, and help needed.
  /// Never exposes booking codes, patient names, or notes.
  Future<List<OpenBooking>> listOpen(Session session) async {
    final rows = await Booking.db.find(
      session,
      where: (t) => t.status.equals(BookingStatus.requested),
      orderBy: (t) => t.visitAt,
      limit: 100,
    );
    return rows.map(toOpenBooking).toList();
  }

  /// Reloads an already-accepted visit for the Helper Dashboard without
  /// exposing the booking code, patient name, or note.
  Future<HelperJob> getHelperJob(Session session, int bookingId) async {
    final booking = await Booking.db.findById(session, bookingId);
    if (booking == null) {
      throw BookingException(
        message: 'Visit not found.',
        errorCode: 'not_found',
      );
    }
    if (booking.status == BookingStatus.requested) {
      throw BookingException(
        message: 'Accept this visit first before opening helper tracking.',
        errorCode: 'invalid_transition',
      );
    }
    return toHelperJob(booking);
  }

  /// Atomically accepts an open booking for a helper.
  ///
  /// Uses a conditional `UPDATE ... WHERE id = ? AND status = 'requested'` so
  /// two helpers clicking Accept at the same instant can never double-accept.
  Future<HelperJob> accept(
    Session session,
    int bookingId,
    String helperName,
  ) async {
    final cleanHelper = validateHelperName(helperName);
    final now = DateTime.now().toUtc();

    final updated = await session.db.transaction<Booking>((transaction) async {
      final rows = await Booking.db.updateWhere(
        session,
        columnValues: (t) => [
          t.status(BookingStatus.accepted),
          t.helperName(cleanHelper),
          t.acceptedAt(now),
          t.updatedAt(now),
        ],
        where: (t) =>
            t.id.equals(bookingId) & t.status.equals(BookingStatus.requested),
        transaction: transaction,
      );

      if (rows.isNotEmpty) {
        return rows.first;
      }

      final existing = await Booking.db.findById(
        session,
        bookingId,
        transaction: transaction,
      );
      if (existing == null) {
        throw BookingException(
          message: 'This visit request was not found.',
          errorCode: 'not_found',
        );
      }
      throw BookingException(
        message: 'This visit was already accepted by another helper.',
        errorCode: 'already_accepted',
      );
    });

    await _notifyBookingUpdated(session, updated);
    await _notifyOpenBookings(session, updated);
    return toHelperJob(updated);
  }

  /// Advances a booking strictly one step forward:
  /// Accepted -> Reached -> In queue -> With doctor -> Done.
  ///
  /// Rejects skipping steps, moving backwards, or advancing past Done.
  Future<HelperJob> advance(
    Session session,
    int bookingId,
    BookingStatus nextStatus,
  ) async {
    if (nextStatus == BookingStatus.requested ||
        nextStatus == BookingStatus.accepted) {
      throw BookingException(
        message:
            'Use accept to claim a requested visit, then advance one step at a time.',
        errorCode: 'invalid_transition',
      );
    }

    final expectedCurrent = switch (nextStatus) {
      BookingStatus.reached => BookingStatus.accepted,
      BookingStatus.inQueue => BookingStatus.reached,
      BookingStatus.withDoctor => BookingStatus.inQueue,
      BookingStatus.done => BookingStatus.withDoctor,
      BookingStatus.requested || BookingStatus.accepted =>
        throw StateError('Handled above'),
    };

    final now = DateTime.now().toUtc();

    final updated = await session.db.transaction<Booking>((transaction) async {
      final rows = await Booking.db.updateWhere(
        session,
        columnValues: (t) => [
          t.status(nextStatus),
          t.updatedAt(now),
          if (nextStatus == BookingStatus.reached) t.reachedAt(now),
          if (nextStatus == BookingStatus.inQueue) t.inQueueAt(now),
          if (nextStatus == BookingStatus.withDoctor) t.withDoctorAt(now),
          if (nextStatus == BookingStatus.done) t.doneAt(now),
        ],
        where: (t) =>
            t.id.equals(bookingId) & t.status.equals(expectedCurrent),
        transaction: transaction,
      );

      if (rows.isNotEmpty) {
        return rows.first;
      }

      final existing = await Booking.db.findById(
        session,
        bookingId,
        transaction: transaction,
      );
      if (existing == null) {
        throw BookingException(
          message: 'This visit request was not found.',
          errorCode: 'not_found',
        );
      }

      if (existing.status == BookingStatus.done) {
        throw BookingException(
          message: 'This visit is already marked as Done.',
          errorCode: 'invalid_transition',
        );
      }

      final allowed = nextBookingStatus(existing.status);
      final allowedLabel =
          allowed == null ? 'none' : bookingStatusLabel(allowed);
      throw BookingException(
        message:
            'Cannot skip from "${bookingStatusLabel(existing.status)}" to "${bookingStatusLabel(nextStatus)}". Next allowed step is "$allowedLabel".',
        errorCode: 'invalid_transition',
      );
    });

    await _notifyBookingUpdated(session, updated);
    return toHelperJob(updated);
  }

  /// Live stream for the Family Tracking screen.
  /// Yields the current [Booking] immediately, then pushes every update.
  Stream<Booking> watchBooking(Session session, String code) async* {
    final normalized = normalizeBookingCode(code);
    final initial = await getByCode(session, normalized);
    yield initial;

    final updates = session.messages.createStream<Booking>(
      _bookingChannel(normalized),
    );
    await for (final update in updates) {
      yield update;
    }
  }

  /// Live stream for the Helper Dashboard.
  /// Yields the current privacy-safe open list immediately, then refreshes on
  /// every new request or accept event.
  Stream<List<OpenBooking>> watchOpenBookings(Session session) async* {
    yield await listOpen(session);

    final events = session.messages.createStream<OpenBooking>(
      _openBookingsChannel,
    );
    await for (final _ in events) {
      yield await listOpen(session);
    }
  }

  Future<void> _notifyBookingUpdated(Session session, Booking booking) async {
    await session.messages.postMessage(
      _bookingChannel(booking.code),
      booking,
    );
  }

  Future<void> _notifyOpenBookings(Session session, Booking booking) async {
    await session.messages.postMessage(
      _openBookingsChannel,
      toOpenBooking(booking),
    );
  }
}
