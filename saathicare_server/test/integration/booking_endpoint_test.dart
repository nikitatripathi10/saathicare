import 'package:saathicare_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given BookingEndpoint', (sessionBuilder, endpoints) {
    CreateBookingRequest sampleRequest({
      String firstName = 'Asha',
      String hospital = 'CityCare General Hospital',
      String helpNeeded = 'Registration & queue support',
      String? note = 'Please wait near Main Reception',
    }) {
      return CreateBookingRequest(
        patientFirstName: firstName,
        hospital: hospital,
        visitAt: DateTime.now().toUtc().add(const Duration(hours: 3)),
        helpNeeded: helpNeeded,
        note: note,
      );
    }

    test('create generates unique code and getByCode normalizes case', () async {
      final created = await endpoints.booking.create(
        sessionBuilder,
        sampleRequest(),
      );

      expect(created.id, isNotNull);
      expect(
        RegExp(r'^SC-[2-9A-HJ-NP-Z]{4}-[2-9A-HJ-NP-Z]{4}$').hasMatch(created.code),
        isTrue,
      );
      expect(created.status, BookingStatus.requested);
      expect(created.helperName, isNull);
      expect(created.createdAt, isNotNull);

      final fetched = await endpoints.booking.getByCode(
        sessionBuilder,
        '  ${created.code.toLowerCase()}  ',
      );
      expect(fetched.id, created.id);
      expect(fetched.patientFirstName, 'Asha');
    });

    test('getByCode throws friendly not_found for unknown code', () async {
      expect(
        () => endpoints.booking.getByCode(sessionBuilder, 'SC-ZZZZ-ZZZZ'),
        throwsA(
          isA<BookingException>().having(
            (e) => e.errorCode,
            'errorCode',
            'not_found',
          ),
        ),
      );
    });

    test('listOpen returns only hospital, time, and helpNeeded (no code)', () async {
      final created = await endpoints.booking.create(
        sessionBuilder,
        sampleRequest(firstName: 'Mohan', note: 'Secret family note'),
      );

      final open = await endpoints.booking.listOpen(sessionBuilder);
      final match = open.firstWhere((item) => item.id == created.id);

      expect(match.hospital, 'CityCare General Hospital');
      expect(match.helpNeeded, 'Registration & queue support');
      expect(match.status, BookingStatus.requested);

      final json = match.toJson();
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
      expect(job.acceptedAt, isNotNull);
      expect(job.toJson().containsKey('code'), isFalse);
      expect(job.toJson().containsKey('patientFirstName'), isFalse);
      expect(job.toJson().containsKey('note'), isFalse);

      // Accepted booking disappears from open list.
      final openAfter = await endpoints.booking.listOpen(sessionBuilder);
      expect(openAfter.any((item) => item.id == created.id), isFalse);

      // Second accept must fail with already_accepted.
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

    test('advance enforces strict sequence with no skipping and records timestamps', () async {
      final created = await endpoints.booking.create(
        sessionBuilder,
        sampleRequest(),
      );
      final id = created.id!;

      // Cannot jump straight to reached before accepting.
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

      // Cannot skip from accepted -> inQueue.
      await expectLater(
        () => endpoints.booking.advance(sessionBuilder, id, BookingStatus.inQueue),
        throwsA(
          isA<BookingException>().having(
            (e) => e.errorCode,
            'errorCode',
            'invalid_transition',
          ),
        ),
      );

      final reached = await endpoints.booking.advance(
        sessionBuilder,
        id,
        BookingStatus.reached,
      );
      expect(reached.status, BookingStatus.reached);
      expect(reached.reachedAt, isNotNull);

      // Cannot go backwards from reached -> accepted.
      await expectLater(
        () => endpoints.booking.advance(sessionBuilder, id, BookingStatus.accepted),
        throwsA(
          isA<BookingException>().having(
            (e) => e.errorCode,
            'errorCode',
            'invalid_transition',
          ),
        ),
      );

      final inQueue = await endpoints.booking.advance(
        sessionBuilder,
        id,
        BookingStatus.inQueue,
      );
      expect(inQueue.inQueueAt, isNotNull);

      final withDoctor = await endpoints.booking.advance(
        sessionBuilder,
        id,
        BookingStatus.withDoctor,
      );
      expect(withDoctor.withDoctorAt, isNotNull);

      final done = await endpoints.booking.advance(
        sessionBuilder,
        id,
        BookingStatus.done,
      );
      expect(done.status, BookingStatus.done);
      expect(done.doneAt, isNotNull);

      // Cannot advance past done.
      await expectLater(
        () => endpoints.booking.advance(sessionBuilder, id, BookingStatus.done),
        throwsA(
          isA<BookingException>().having(
            (e) => e.errorCode,
            'errorCode',
            'invalid_transition',
          ),
        ),
      );

      // Family view sees every recorded timestamp.
      final tracked = await endpoints.booking.getByCode(
        sessionBuilder,
        created.code,
      );
      expect(tracked.helperName, 'Ananya');
      expect(tracked.acceptedAt, isNotNull);
      expect(tracked.reachedAt, isNotNull);
      expect(tracked.inQueueAt, isNotNull);
      expect(tracked.withDoctorAt, isNotNull);
      expect(tracked.doneAt, isNotNull);
    });
  });
}

