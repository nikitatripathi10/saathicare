import 'package:serverpod/serverpod.dart';

import '../admin/admin_endpoint.dart';
import '../generated/protocol.dart';
import 'booking_rules.dart';

/// Core endpoint for SaathiCare multi-category companion bookings.
///
/// Safety and reliability guarantees:
/// - Strict input validation on every write.
/// - Privacy by design: companion-facing methods return [OpenBooking] or
///   [HelperJob], which never contain `code`, `patientFirstName`, or `note`.
/// - Atomic compare-and-swap updates prevent double-accepting, invalid skips,
///   and cancelling after acceptance.
/// - Multi-channel real-time updates via Serverpod `MessageCentral`.
class BookingEndpoint extends Endpoint {
  static const String _openBookingsChannel = 'open-bookings';

  static String _bookingChannel(String normalizedCode) =>
      'booking-$normalizedCode';

  static String _updatesChannel(int bookingId) => 'visit-updates-$bookingId';

  /// Creates a new companion booking with a unique hard-to-guess code.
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
            category: clean.category,
            urgency: clean.urgency,
            hospital: clean.hospital,
            visitAt: clean.visitAt,
            helpNeeded: clean.helpNeeded,
            note: clean.note,
            helperName: null,
            estimatedMinutes: null,
            status: BookingStatus.requested,
            rating: null,
            reviewComment: null,
            ratedAt: null,
            cancelledAt: null,
            cancelReason: null,
            sosTriggered: false,
            sosNote: null,
            sosTriggeredAt: null,
            sosResolvedAt: null,
            createdAt: now,
            acceptedAt: null,
            reachedAt: null,
            inQueueAt: null,
            withDoctorAt: null,
            doneAt: null,
            updatedAt: now,
          ),
        );

        await _logSystemUpdate(
          session,
          created.id!,
          '${serviceCategoryLabel(created.category)} request created'
          '${created.urgency == BookingUrgency.priority ? ' (Priority)' : ''}.',
        );
        await _notifyOpenBookings(session, created);
        await AdminEndpoint.notifyAdmin(session);
        return created;
      } on DatabaseException catch (e) {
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

  /// Looks up a booking by its private family tracking code.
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
        message:
            'No visit found for code "$normalized". Double-check and try again.',
        errorCode: 'not_found',
      );
    }
    return booking;
  }

  /// Lists all open (`requested`) bookings for the Companion Dashboard.
  ///
  /// Returns [OpenBooking] only: id, category, urgency, location, time, help needed, status.
  /// Never exposes booking codes, names, or private notes.
  Future<List<OpenBooking>> listOpen(Session session) async {
    return listOpenByCategory(session, null);
  }

  /// Lists open (`requested`) bookings optionally filtered by [ServiceCategory].
  /// Priority bookings are sorted first, then by soonest visit time.
  Future<List<OpenBooking>> listOpenByCategory(
    Session session,
    ServiceCategory? category,
  ) async {
    final rows = await Booking.db.find(
      session,
      where: (t) => category == null
          ? t.status.equals(BookingStatus.requested)
          : (t.status.equals(BookingStatus.requested) &
              t.category.equals(category)),
      orderBy: (t) => t.visitAt.asc(),
      limit: 100,
    );
    rows.sort((a, b) {
      if (a.urgency != b.urgency) {
        return a.urgency == BookingUrgency.priority ? -1 : 1;
      }
      return a.visitAt.compareTo(b.visitAt);
    });
    return rows.map(toOpenBooking).toList();
  }

  /// Reloads an already-accepted visit for the Companion Dashboard without
  /// exposing the booking code, care recipient name, or private note.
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
        message: 'Accept this visit first before opening active tracking.',
        errorCode: 'invalid_transition',
      );
    }
    return toHelperJob(booking);
  }

  /// Atomically accepts an open booking for a companion.
  /// Blocks double-accepting across concurrent requests.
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
      if (existing.status == BookingStatus.cancelled) {
        throw BookingException(
          message: 'This visit request was cancelled.',
          errorCode: 'already_cancelled',
        );
      }
      throw BookingException(
        message: 'This visit was already accepted by another companion.',
        errorCode: 'already_accepted',
      );
    });

    await _logSystemUpdate(
      session,
      updated.id!,
      '$cleanHelper accepted this request and is preparing to assist.',
    );
    await _notifyBookingUpdated(session, updated);
    await _notifyOpenBookings(session, updated);
    await AdminEndpoint.notifyAdmin(session);
    return toHelperJob(updated);
  }

  /// Advances a booking strictly one step forward:
  /// Accepted -> Reached -> In queue -> With doctor -> Done.
  /// Rejects skipping steps, moving backwards, or advancing cancelled/done visits.
  Future<HelperJob> advance(
    Session session,
    int bookingId,
    BookingStatus nextStatus,
  ) async {
    if (nextStatus == BookingStatus.requested ||
        nextStatus == BookingStatus.accepted ||
        nextStatus == BookingStatus.cancelled) {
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
      BookingStatus.requested ||
      BookingStatus.accepted ||
      BookingStatus.cancelled =>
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
      if (existing.status == BookingStatus.cancelled) {
        throw BookingException(
          message: 'This visit was cancelled and cannot be updated.',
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

    if (nextStatus == BookingStatus.done && updated.helperName != null) {
      await _incrementCompanionCompleted(session, updated.helperName!);
    }

    await _logSystemUpdate(
      session,
      updated.id!,
      'Status updated to ${bookingStatusLabel(nextStatus)}.',
    );
    await _notifyBookingUpdated(session, updated);
    await AdminEndpoint.notifyAdmin(session);
    return toHelperJob(updated);
  }

  /// Updates the live ETA shared by the companion.
  Future<HelperJob> setEta(
    Session session,
    int bookingId,
    int estimatedMinutes,
  ) async {
    final cleanEta = validateEtaMinutes(estimatedMinutes);
    final now = DateTime.now().toUtc();

    final existing = await Booking.db.findById(session, bookingId);
    if (existing == null) {
      throw BookingException(
        message: 'Visit not found.',
        errorCode: 'not_found',
      );
    }
    if (existing.status == BookingStatus.done ||
        existing.status == BookingStatus.cancelled) {
      throw BookingException(
        message: 'Cannot update ETA for a finished or cancelled visit.',
        errorCode: 'invalid_transition',
      );
    }

    final updated = await Booking.db.updateRow(
      session,
      existing.copyWith(estimatedMinutes: cleanEta, updatedAt: now),
    );
    await _logSystemUpdate(
      session,
      bookingId,
      'Estimated arrival / completion updated to ~$cleanEta mins.',
    );
    await _notifyBookingUpdated(session, updated);
    return toHelperJob(updated);
  }

  /// Adds a live note from the companion to the Care Log.
  Future<VisitUpdate> addCompanionUpdate(
    Session session,
    int bookingId,
    String helperName,
    String message,
  ) async {
    final cleanName = validateHelperName(helperName);
    final cleanMessage = validateUpdateMessage(message);

    final booking = await Booking.db.findById(session, bookingId);
    if (booking == null) {
      throw BookingException(
        message: 'Visit not found.',
        errorCode: 'not_found',
      );
    }
    if (booking.status == BookingStatus.requested ||
        booking.status == BookingStatus.cancelled) {
      throw BookingException(
        message: 'Updates can only be posted on active or completed visits.',
        errorCode: 'invalid_transition',
      );
    }

    final saved = await _insertUpdate(
      session,
      bookingId: bookingId,
      senderRole: 'companion',
      senderName: cleanName,
      message: cleanMessage,
    );
    await _notifyBookingUpdated(session, booking);
    return saved;
  }

  /// Adds a live check-in note from the family (via private booking code).
  Future<VisitUpdate> addFamilyMessage(
    Session session,
    String code,
    String message,
  ) async {
    final booking = await getByCode(session, code);
    final cleanMessage = validateUpdateMessage(message);
    if (booking.status == BookingStatus.cancelled) {
      throw BookingException(
        message: 'Cannot send messages on a cancelled visit.',
        errorCode: 'invalid_transition',
      );
    }

    return _insertUpdate(
      session,
      bookingId: booking.id!,
      senderRole: 'family',
      senderName: 'Family',
      message: cleanMessage,
    );
  }

  /// Returns chronological Care Log messages for a family tracking code.
  Future<List<VisitUpdate>> listVisitUpdates(
    Session session,
    String code,
  ) async {
    final booking = await getByCode(session, code);
    return BookingEndpoint._findUpdatesByBookingId(session, booking.id!);
  }

  /// Returns chronological Care Log messages for an accepted companion visit.
  Future<List<VisitUpdate>> listHelperUpdates(
    Session session,
    int bookingId,
  ) async {
    final booking = await Booking.db.findById(session, bookingId);
    if (booking == null) {
      throw BookingException(
        message: 'Visit not found.',
        errorCode: 'not_found',
      );
    }
    return _findUpdatesByBookingId(session, bookingId);
  }

  /// Allows a family to cancel a booking before it is completed.
  Future<Booking> cancelByCode(
    Session session,
    String code,
    String? reason,
  ) async {
    final existing = await getByCode(session, code);
    final now = DateTime.now().toUtc();
    final cleanReason = (reason == null || reason.trim().isEmpty)
        ? 'Cancelled by family'
        : reason.trim().substring(
            0,
            reason.trim().length > 160 ? 160 : reason.trim().length,
          );

    if (existing.status == BookingStatus.done) {
      throw BookingException(
        message: 'Completed visits cannot be cancelled.',
        errorCode: 'invalid_transition',
      );
    }
    if (existing.status == BookingStatus.cancelled) {
      return existing;
    }

    final updated = await session.db.transaction<Booking>((transaction) async {
      final rows = await Booking.db.updateWhere(
        session,
        columnValues: (t) => [
          t.status(BookingStatus.cancelled),
          t.cancelledAt(now),
          t.cancelReason(cleanReason),
          t.updatedAt(now),
        ],
        where: (t) =>
            t.id.equals(existing.id!) &
            t.status.notEquals(BookingStatus.done) &
            t.status.notEquals(BookingStatus.cancelled),
        transaction: transaction,
      );
      if (rows.isNotEmpty) return rows.first;
      return existing;
    });

    await _logSystemUpdate(session, updated.id!, 'Visit cancelled: $cleanReason.');
    await _notifyBookingUpdated(session, updated);
    await _notifyOpenBookings(session, updated);
    await AdminEndpoint.notifyAdmin(session);
    return updated;
  }

  /// Raises an urgent SOS attention flag on an active visit.
  Future<Booking> triggerSos(
    Session session,
    String code,
    String? note,
  ) async {
    final existing = await getByCode(session, code);
    if (existing.status == BookingStatus.done ||
        existing.status == BookingStatus.cancelled) {
      throw BookingException(
        message: 'SOS alerts can only be raised on open or active visits.',
        errorCode: 'invalid_transition',
      );
    }

    final now = DateTime.now().toUtc();
    final cleanNote = (note == null || note.trim().isEmpty)
        ? 'Urgent assistance requested by family.'
        : note.trim().substring(
            0,
            note.trim().length > 160 ? 160 : note.trim().length,
          );

    final updated = await Booking.db.updateRow(
      session,
      existing.copyWith(
        sosTriggered: true,
        sosNote: cleanNote,
        sosTriggeredAt: now,
        sosResolvedAt: null,
        updatedAt: now,
      ),
    );

    await _logSystemUpdate(session, updated.id!, 'SOS Alert raised: $cleanNote');
    await _notifyBookingUpdated(session, updated);
    await AdminEndpoint.notifyAdmin(session);
    return updated;
  }

  /// Marks an active SOS alert as resolved from Operations.
  Future<AdminBookingSummary> resolveSos(
    Session session,
    int bookingId,
  ) async {
    final existing = await Booking.db.findById(session, bookingId);
    if (existing == null) {
      throw BookingException(
        message: 'Visit not found.',
        errorCode: 'not_found',
      );
    }

    final now = DateTime.now().toUtc();
    final updated = await Booking.db.updateRow(
      session,
      existing.copyWith(
        sosTriggered: false,
        sosResolvedAt: now,
        updatedAt: now,
      ),
    );

    await _logSystemUpdate(
      session,
      updated.id!,
      'SOS alert resolved by SaathiCare Operations.',
    );
    await _notifyBookingUpdated(session, updated);
    await AdminEndpoint.notifyAdmin(session);
    return toAdminSummary(updated);
  }

  /// Submits a 1-5 star family rating and optional review after a visit completes.
  Future<Booking> rateVisit(
    Session session,
    String code,
    int rating,
    String? comment,
  ) async {
    final cleanRating = validateRating(rating);
    final existing = await getByCode(session, code);

    if (existing.status != BookingStatus.done) {
      throw BookingException(
        message: 'You can rate the companion once the visit is marked Done.',
        errorCode: 'invalid_transition',
      );
    }
    if (existing.ratedAt != null) {
      throw BookingException(
        message: 'This visit has already been rated. Thank you!',
        errorCode: 'already_rated',
      );
    }

    final cleanComment = (comment == null || comment.trim().isEmpty)
        ? null
        : comment.trim().substring(
            0,
            comment.trim().length > 240 ? 240 : comment.trim().length,
          );
    final now = DateTime.now().toUtc();

    final updated = await Booking.db.updateRow(
      session,
      existing.copyWith(
        rating: cleanRating,
        reviewComment: cleanComment,
        ratedAt: now,
        updatedAt: now,
      ),
    );

    if (updated.helperName != null) {
      await _addCompanionRating(session, updated.helperName!, cleanRating);
    }

    await _logSystemUpdate(
      session,
      updated.id!,
      'Family rated this visit $cleanRating/5 stars.',
    );
    await _notifyBookingUpdated(session, updated);
    await AdminEndpoint.notifyAdmin(session);
    return updated;
  }

  /// Live stream for the Family Tracking screen.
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

  /// Live stream of Care Log updates for a family tracking code.
  Stream<List<VisitUpdate>> watchVisitUpdates(
    Session session,
    String code,
  ) async* {
    final booking = await getByCode(session, code);
    yield await _findUpdatesByBookingId(session, booking.id!);

    final events = session.messages.createStream<VisitUpdate>(
      _updatesChannel(booking.id!),
    );
    await for (final _ in events) {
      yield await _findUpdatesByBookingId(session, booking.id!);
    }
  }

  /// Live stream for the Companion Dashboard open requests feed.
  Stream<List<OpenBooking>> watchOpenBookings(Session session) async* {
    yield await listOpen(session);

    final events = session.messages.createStream<OpenBooking>(
      _openBookingsChannel,
    );
    await for (final _ in events) {
      yield await listOpen(session);
    }
  }

  static Future<List<VisitUpdate>> _findUpdatesByBookingId(
    Session session,
    int bookingId,
  ) {
    return VisitUpdate.db.find(
      session,
      where: (t) => t.bookingId.equals(bookingId),
      orderBy: (t) => t.createdAt,
      limit: 100,
    );
  }

  Future<VisitUpdate> _logSystemUpdate(
    Session session,
    int bookingId,
    String message,
  ) {
    return _insertUpdate(
      session,
      bookingId: bookingId,
      senderRole: 'system',
      senderName: 'SaathiCare',
      message: message,
    );
  }

  Future<VisitUpdate> _insertUpdate(
    Session session, {
    required int bookingId,
    required String senderRole,
    required String senderName,
    required String message,
  }) async {
    final row = await VisitUpdate.db.insertRow(
      session,
      VisitUpdate(
        bookingId: bookingId,
        senderRole: senderRole,
        senderName: senderName,
        message: message,
        createdAt: DateTime.now().toUtc(),
      ),
    );
    await session.messages.postMessage(_updatesChannel(bookingId), row);
    return row;
  }

  Future<void> _incrementCompanionCompleted(
    Session session,
    String helperName,
  ) async {
    final companion = await Companion.db.findFirstRow(
      session,
      where: (t) => t.name.ilike(helperName),
    );
    if (companion == null) return;
    await Companion.db.updateRow(
      session,
      companion.copyWith(completedVisits: companion.completedVisits + 1),
    );
  }

  Future<void> _addCompanionRating(
    Session session,
    String helperName,
    int rating,
  ) async {
    final companion = await Companion.db.findFirstRow(
      session,
      where: (t) => t.name.ilike(helperName),
    );
    if (companion == null) return;
    await Companion.db.updateRow(
      session,
      companion.copyWith(
        ratingSum: companion.ratingSum + rating,
        ratingCount: companion.ratingCount + 1,
      ),
    );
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
