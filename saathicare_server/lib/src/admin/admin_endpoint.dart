import 'package:serverpod/serverpod.dart';

import '../bookings/booking_rules.dart';
import '../generated/protocol.dart';

/// Operations Admin Console endpoint providing live KPIs, category analytics,
/// SOS monitoring, and safe operational controls across SaathiCare.
class AdminEndpoint extends Endpoint {
  static const String _adminChannel = 'admin-overview-events';

  /// Computes a live operational snapshot across bookings and companions.
  Future<AdminOverview> getOverview(Session session) async {
    return _buildOverview(session);
  }

  /// Cancels an open or active visit from Operations.
  Future<AdminBookingSummary> cancelBooking(
    Session session,
    int bookingId,
    String? reason,
  ) async {
    final existing = await Booking.db.findById(session, bookingId);
    if (existing == null) {
      throw BookingException(
        message: 'Visit not found.',
        errorCode: 'not_found',
      );
    }
    if (existing.status == BookingStatus.done) {
      throw BookingException(
        message: 'Completed visits cannot be cancelled.',
        errorCode: 'invalid_transition',
      );
    }

    final cleanReason = (reason == null || reason.trim().isEmpty)
        ? 'Cancelled by Operations'
        : reason.trim();
    final now = DateTime.now().toUtc();

    final updated = await Booking.db.updateRow(
      session,
      existing.copyWith(
        status: BookingStatus.cancelled,
        cancelledAt: now,
        cancelReason: cleanReason,
        sosTriggered: false,
        updatedAt: now,
      ),
    );
    await VisitUpdate.db.insertRow(
      session,
      VisitUpdate(
        bookingId: updated.id!,
        senderRole: 'admin',
        senderName: 'Operations',
        message: 'Visit cancelled: $cleanReason.',
        createdAt: now,
      ),
    );
    await session.messages.postMessage('booking-${updated.code}', updated);
    await session.messages.postMessage('open-bookings', toOpenBooking(updated));
    await notifyAdmin(session);
    return toAdminSummary(updated);
  }

  /// Streams refreshed [AdminOverview] snapshots live whenever state changes.
  Stream<AdminOverview> watchOverview(Session session) async* {
    yield await _buildOverview(session);

    final events = session.messages.createStream<AdminOverview>(_adminChannel);
    await for (final _ in events) {
      yield await _buildOverview(session);
    }
  }

  /// Notifies listening Admin Console tabs to recompute live KPIs.
  static Future<void> notifyAdmin(Session session) async {
    final overview = await _buildOverview(session);
    await session.messages.postMessage(_adminChannel, overview);
  }

  static Future<AdminOverview> _buildOverview(Session session) async {
    final bookings = await Booking.db.find(
      session,
      orderBy: (t) => t.updatedAt.desc(),
      limit: 200,
    );
    final companions = await Companion.db.find(session, limit: 200);

    var openCount = 0;
    var activeCount = 0;
    var completedCount = 0;
    var cancelledCount = 0;
    var sosAlertCount = 0;
    var ratingSum = 0;
    var ratedCount = 0;

    final categoryCounts = <ServiceCategory, int>{
      for (final c in ServiceCategory.values) c: 0,
    };

    for (final b in bookings) {
      categoryCounts[b.category] = (categoryCounts[b.category] ?? 0) + 1;
      switch (b.status) {
        case BookingStatus.requested:
          openCount++;
        case BookingStatus.accepted:
        case BookingStatus.reached:
        case BookingStatus.inQueue:
        case BookingStatus.withDoctor:
          activeCount++;
        case BookingStatus.done:
          completedCount++;
        case BookingStatus.cancelled:
          cancelledCount++;
      }
      if (b.sosTriggered) {
        sosAlertCount++;
      }
      if (b.rating != null) {
        ratingSum += b.rating!;
        ratedCount++;
      }
    }

    final verifiedCompanions = companions.where((c) => c.verified).length;
    final pendingCompanions = companions.where((c) => !c.verified).length;

    return AdminOverview(
      totalBookings: bookings.length,
      openCount: openCount,
      activeCount: activeCount,
      completedCount: completedCount,
      cancelledCount: cancelledCount,
      sosAlertCount: sosAlertCount,
      verifiedCompanions: verifiedCompanions,
      pendingCompanions: pendingCompanions,
      averageRating: ratedCount == 0 ? 0.0 : ratingSum / ratedCount,
      ratedCount: ratedCount,
      categoryBreakdown: [
        for (final entry in categoryCounts.entries)
          CategoryStat(category: entry.key, count: entry.value),
      ],
      recentVisits: bookings.take(40).map(toAdminSummary).toList(),
      generatedAt: DateTime.now().toUtc(),
    );
  }
}
