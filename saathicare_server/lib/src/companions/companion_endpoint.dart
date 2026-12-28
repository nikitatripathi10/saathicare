import 'package:serverpod/serverpod.dart';

import '../admin/admin_endpoint.dart';
import '../bookings/booking_rules.dart';
import '../generated/protocol.dart';

/// Endpoint managing the SaathiCare Companion Care Network and Admin approvals.
class CompanionEndpoint extends Endpoint {
  /// Returns all verified, active companions for public browsing.
  Future<List<Companion>> listVerified(Session session) {
    return Companion.db.find(
      session,
      where: (t) => t.verified.equals(true) & t.active.equals(true),
      orderBy: (t) => t.completedVisits.desc(),
      limit: 100,
    );
  }

  /// Returns all registered companions (verified & pending) for the Admin Console.
  Future<List<Companion>> listAll(Session session) {
    return Companion.db.find(
      session,
      orderByList: (t) => [
        t.verified.asc(),
        t.createdAt.desc(),
      ],
      limit: 100,
    );
  }

  /// Registers a new companion applicant. Starts pending Admin approval (`verified: false`).
  Future<Companion> register(
    Session session,
    String name,
    String city,
    ServiceCategory specialty,
    String languages,
    String bio,
  ) async {
    final clean = validateCompanionProfile(
      name: name,
      city: city,
      languages: languages,
      bio: bio,
    );

    final created = await Companion.db.insertRow(
      session,
      Companion(
        name: clean.name,
        city: clean.city,
        specialty: specialty,
        languages: clean.languages,
        bio: clean.bio,
        verified: false,
        active: true,
        completedVisits: 0,
        ratingSum: 0,
        ratingCount: 0,
        createdAt: DateTime.now().toUtc(),
      ),
    );
    await AdminEndpoint.notifyAdmin(session);
    return created;
  }

  /// Approves or revokes verification for a companion from the Admin Console.
  Future<Companion> setVerified(
    Session session,
    int companionId,
    bool verified,
  ) async {
    final existing = await Companion.db.findById(session, companionId);
    if (existing == null) {
      throw BookingException(
        message: 'Companion profile not found.',
        errorCode: 'not_found',
      );
    }
    final updated = await Companion.db.updateRow(
      session,
      existing.copyWith(verified: verified),
    );
    await AdminEndpoint.notifyAdmin(session);
    return updated;
  }

  /// Toggles active availability status for a companion.
  Future<Companion> setActive(
    Session session,
    int companionId,
    bool active,
  ) async {
    final existing = await Companion.db.findById(session, companionId);
    if (existing == null) {
      throw BookingException(
        message: 'Companion profile not found.',
        errorCode: 'not_found',
      );
    }
    final updated = await Companion.db.updateRow(
      session,
      existing.copyWith(active: active),
    );
    await AdminEndpoint.notifyAdmin(session);
    return updated;
  }

  /// Seeds initial Care Network companions once if the table is empty.
  static Future<void> seedDefaultsIfEmpty(Session session) async {
    final existingCount = await Companion.db.count(session);
    if (existingCount > 0) return;

    final now = DateTime.now().toUtc();
    await Companion.db.insert(session, [
      Companion(
        name: 'Priya Sharma',
        city: 'Bengaluru',
        specialty: ServiceCategory.hospital,
        languages: 'English, Hindi, Kannada',
        bio: 'Former clinic coordinator specializing in OPD navigation and senior mobility.',
        verified: true,
        active: true,
        completedVisits: 48,
        ratingSum: 235,
        ratingCount: 48,
        createdAt: now.subtract(const Duration(days: 90)),
      ),
      Companion(
        name: 'Arjun Nair',
        city: 'Mumbai',
        specialty: ServiceCategory.travel,
        languages: 'English, Hindi, Marathi',
        bio: 'Calm airport and railway station escort helping families travel stress-free.',
        verified: true,
        active: true,
        completedVisits: 31,
        ratingSum: 151,
        ratingCount: 31,
        createdAt: now.subtract(const Duration(days: 65)),
      ),
      Companion(
        name: 'Meera Iyer',
        city: 'Chennai',
        specialty: ServiceCategory.bank,
        languages: 'English, Tamil, Hindi',
        bio: 'Patient guide for banking visits, pension paperwork, and document verification.',
        verified: true,
        active: true,
        completedVisits: 27,
        ratingSum: 132,
        ratingCount: 27,
        createdAt: now.subtract(const Duration(days: 45)),
      ),
      Companion(
        name: 'Rohan Verma',
        city: 'New Delhi',
        specialty: ServiceCategory.techHelp,
        languages: 'Hindi, English, Punjabi',
        bio: 'Helps parents with smartphones, video calls, medicine delivery, and bill apps.',
        verified: true,
        active: true,
        completedVisits: 19,
        ratingSum: 93,
        ratingCount: 19,
        createdAt: now.subtract(const Duration(days: 30)),
      ),
      Companion(
        name: 'Ananya Sen',
        city: 'Kolkata',
        specialty: ServiceCategory.checkin,
        languages: 'English, Bengali, Hindi',
        bio: 'Friendly home wellness visitor passionate about elder companionship and care.',
        verified: false,
        active: true,
        completedVisits: 0,
        ratingSum: 0,
        ratingCount: 0,
        createdAt: now.subtract(const Duration(days: 2)),
      ),
    ]);
  }
}
