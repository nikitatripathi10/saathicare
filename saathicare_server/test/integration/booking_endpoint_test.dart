import 'package:saathicare_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given SaathiCare endpoints', (sessionBuilder, endpoints) {
    CreateBookingRequest sampleRequest({
      String firstName = 'Asha',
      String hospital = 'CityCare General Hospital',
      String helpNeeded = 'Registration & queue support',
      String? note = 'Please wait near Main Reception',
      ServiceCategory category = ServiceCategory.hospital,
      BookingUrgency urgency = BookingUrgency.standard,
    }) {
      return CreateBookingRequest(
        patientFirstName: firstName,
        hospital: hospital,
        visitAt: DateTime.now().toUtc().add(const Duration(hours: 3)),
        helpNeeded: helpNeeded,
        note: note,
        category: category,
        urgency: urgency,
      );
    }

    test('create generates unique code and getByCode normalizes case', () async {
      final created = await endpoints.booking.create(
        sessionBuilder,
        sampleRequest(
          category: ServiceCategory.travel,
          urgency: BookingUrgency.priority,
        ),
      );

      expect(created.id, isNotNull);
      expect(created.category, ServiceCategory.travel);
      expect(created.urgency, BookingUrgency.priority);
      expect(
        RegExp(r'^SC-[2-9A-HJ-NP-Z]{4}-[2-9A-HJ-NP-Z]{4}$')
            .hasMatch(created.code),
        isTrue,
      );

      final fetched = await endpoints.booking.getByCode(
        sessionBuilder,
        '  ${created.code.toLowerCase()}  ',
      );
      expect(fetched.id, created.id);
      expect(fetched.patientFirstName, 'Asha');
    });

    test('listOpenByCategory filters correctly and strips private fields', () async {
      final hospitalBooking = await endpoints.booking.create(
        sessionBuilder,
        sampleRequest(category: ServiceCategory.hospital),
      );
      final bankBooking = await endpoints.booking.create(
        sessionBuilder,
        sampleRequest(
          category: ServiceCategory.bank,
          hospital: 'National Bank Branch',
          helpNeeded: 'Passbook & KYC update',
        ),
      );

      final bankOnly = await endpoints.booking.listOpenByCategory(
        sessionBuilder,
        ServiceCategory.bank,
      );
      expect(bankOnly.any((b) => b.id == bankBooking.id), isTrue);
      expect(bankOnly.any((b) => b.id == hospitalBooking.id), isFalse);

      final json = bankOnly.first.toJson();
      expect(json.containsKey('code'), isFalse);
      expect(json.containsKey('patientFirstName'), isFalse);
      expect(json.containsKey('note'), isFalse);
    });

    test('accept blocks double accepting and hides booking code', () async {
      final created = await endpoints.booking.create(
        sessionBuilder,
        sampleRequest(),
      );

      final job = await endpoints.booking.accept(
        sessionBuilder,
        created.id!,
        'Priya',
      );
      expect(job.status, BookingStatus.accepted);
      expect(job.helperName, 'Priya');
      expect(job.toJson().containsKey('code'), isFalse);
      expect(job.toJson().containsKey('patientFirstName'), isFalse);
      expect(job.toJson().containsKey('note'), isFalse);

      await expectLater(
        () => endpoints.booking.accept(sessionBuilder, created.id!, 'Rahul'),
        throwsA(
          isA<BookingException>().having(
            (e) => e.errorCode,
            'errorCode',
            'already_accepted',
          ),
        ),
      );
    });

    test('advance enforces strict sequence, ETA, care log, SOS, and rating', () async {
      final companion = await endpoints.companion.register(
        sessionBuilder,
        'Ananya',
        'Bengaluru',
        ServiceCategory.hospital,
        'English, Hindi',
        'Dedicated hospital and elder care companion with calm support.',
      );
      expect(companion.verified, isFalse);

      final verified = await endpoints.companion.setVerified(
        sessionBuilder,
        companion.id!,
        true,
      );
      expect(verified.verified, isTrue);

      final created = await endpoints.booking.create(
        sessionBuilder,
        sampleRequest(),
      );
      final id = created.id!;

      await expectLater(
        () => endpoints.booking.advance(sessionBuilder, id, BookingStatus.reached),
        throwsA(
          isA<BookingException>().having(
            (e) => e.errorCode,
            'errorCode',
            'invalid_transition',
          ),
        ),
      );

      await endpoints.booking.accept(sessionBuilder, id, 'Ananya');

      final withEta = await endpoints.booking.setEta(sessionBuilder, id, 18);
      expect(withEta.estimatedMinutes, 18);

      await endpoints.booking.addCompanionUpdate(
        sessionBuilder,
        id,
        'Ananya',
        'Checked in at reception desk.',
      );
      await endpoints.booking.addFamilyMessage(
        sessionBuilder,
        created.code,
        'Thank you, please confirm counter number!',
      );

      final updates = await endpoints.booking.listVisitUpdates(
        sessionBuilder,
        created.code,
      );
      expect(updates.any((u) => u.senderRole == 'companion'), isTrue);
      expect(updates.any((u) => u.senderRole == 'family'), isTrue);

      final sosRaised = await endpoints.booking.triggerSos(
        sessionBuilder,
        created.code,
        'Need wheelchair urgently at gate',
      );
      expect(sosRaised.sosTriggered, isTrue);

      final overviewWithSos = await endpoints.admin.getOverview(sessionBuilder);
      expect(overviewWithSos.sosAlertCount, greaterThanOrEqualTo(1));
      expect(
        overviewWithSos.recentVisits
            .firstWhere((v) => v.id == id)
            .maskedCode
            .contains('••••'),
        isTrue,
      );

      final resolved = await endpoints.booking.resolveSos(sessionBuilder, id);
      expect(resolved.sosTriggered, isFalse);

      await expectLater(
        () => endpoints.booking.advance(sessionBuilder, id, BookingStatus.inQueue),
        throwsA(isA<BookingException>()),
      );

      await endpoints.booking.advance(sessionBuilder, id, BookingStatus.reached);
      await endpoints.booking.advance(sessionBuilder, id, BookingStatus.inQueue);
      await endpoints.booking.advance(
        sessionBuilder,
        id,
        BookingStatus.withDoctor,
      );
      await endpoints.booking.advance(sessionBuilder, id, BookingStatus.done);

      final rated = await endpoints.booking.rateVisit(
        sessionBuilder,
        created.code,
        5,
        'Very caring and punctual!',
      );
      expect(rated.rating, 5);

      await expectLater(
        () => endpoints.booking.rateVisit(
          sessionBuilder,
          created.code,
          4,
          'Duplicate',
        ),
        throwsA(
          isA<BookingException>().having(
            (e) => e.errorCode,
            'errorCode',
            'already_rated',
          ),
        ),
      );

      final companionsAfter = await endpoints.companion.listVerified(
        sessionBuilder,
      );
      final updatedAnanya = companionsAfter.firstWhere(
        (c) => c.id == companion.id,
      );
      expect(updatedAnanya.completedVisits, 1);
      expect(updatedAnanya.ratingSum, 5);
      expect(updatedAnanya.ratingCount, 1);
    });

    test('cancelByCode removes booking from open list and blocks accept', () async {
      final created = await endpoints.booking.create(
        sessionBuilder,
        sampleRequest(category: ServiceCategory.groceries),
      );
      final cancelled = await endpoints.booking.cancelByCode(
        sessionBuilder,
        created.code,
        'Schedule changed',
      );
      expect(cancelled.status, BookingStatus.cancelled);

      final open = await endpoints.booking.listOpen(sessionBuilder);
      expect(open.any((b) => b.id == created.id), isFalse);

      await expectLater(
        () => endpoints.booking.accept(sessionBuilder, created.id!, 'Priya'),
        throwsA(
          isA<BookingException>().having(
            (e) => e.errorCode,
            'errorCode',
            'already_cancelled',
          ),
        ),
      );
    });
  });
}
