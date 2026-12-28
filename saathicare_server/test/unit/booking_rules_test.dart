import 'package:saathicare_server/src/bookings/booking_rules.dart';
import 'package:saathicare_server/src/generated/protocol.dart';
import 'package:test/test.dart';

void main() {
  group('generateBookingCode & maskBookingCode', () {
    test('matches SC-XXXX-XXXX format with unambiguous characters', () {
      final regex = RegExp(r'^SC-[2-9A-HJ-NP-Z]{4}-[2-9A-HJ-NP-Z]{4}$');
      final codes = List.generate(200, (_) => generateBookingCode());

      for (final code in codes) {
        expect(regex.hasMatch(code), isTrue, reason: 'Invalid code: $code');
      }
      expect(codes.toSet().length, 200);
    });

    test('masks booking code cleanly for admin overview', () {
      expect(maskBookingCode('SC-7K4M-9P2X'), 'SC-••••-9P2X');
      expect(maskBookingCode('SHORTCODE'), '••••CODE');
    });
  });

  group('status order rules', () {
    test('advances strictly one step at a time and stops at done/cancelled', () {
      expect(nextBookingStatus(BookingStatus.requested), BookingStatus.accepted);
      expect(nextBookingStatus(BookingStatus.accepted), BookingStatus.reached);
      expect(nextBookingStatus(BookingStatus.reached), BookingStatus.inQueue);
      expect(nextBookingStatus(BookingStatus.inQueue), BookingStatus.withDoctor);
      expect(nextBookingStatus(BookingStatus.withDoctor), BookingStatus.done);
      expect(nextBookingStatus(BookingStatus.done), isNull);
      expect(nextBookingStatus(BookingStatus.cancelled), isNull);
    });
  });

  group('input validation', () {
    final now = DateTime.utc(2026, 12, 28, 12, 0);

    test('accepts and trims valid multi-category request', () {
      final clean = validateCreateRequest(
        CreateBookingRequest(
          patientFirstName: '  Ramesh  ',
          hospital: '  State Bank Main Branch  ',
          visitAt: now.add(const Duration(hours: 2)),
          helpNeeded: '  Pension KYC & passbook update  ',
          note: '   Meet at Gate 2   ',
          category: ServiceCategory.bank,
          urgency: BookingUrgency.priority,
        ),
        nowUtc: now,
      );

      expect(clean.patientFirstName, 'Ramesh');
      expect(clean.hospital, 'State Bank Main Branch');
      expect(clean.helpNeeded, 'Pension KYC & passbook update');
      expect(clean.note, 'Meet at Gate 2');
      expect(clean.category, ServiceCategory.bank);
      expect(clean.urgency, BookingUrgency.priority);
    });

    test('rejects invalid first name with numbers', () {
      expect(
        () => validateCreateRequest(
          CreateBookingRequest(
            patientFirstName: 'Ramesh123',
            hospital: 'CityCare General Hospital',
            visitAt: now.add(const Duration(hours: 2)),
            helpNeeded: 'OPD companion',
          ),
          nowUtc: now,
        ),
        throwsA(isA<BookingException>()),
      );
    });

    test('rejects past visit date', () {
      expect(
        () => validateCreateRequest(
          CreateBookingRequest(
            patientFirstName: 'Asha',
            hospital: 'CityCare General Hospital',
            visitAt: now.subtract(const Duration(hours: 2)),
            helpNeeded: 'OPD companion',
          ),
          nowUtc: now,
        ),
        throwsA(isA<BookingException>()),
      );
    });

    test('rejects overly long note', () {
      expect(
        () => validateCreateRequest(
          CreateBookingRequest(
            patientFirstName: 'Asha',
            hospital: 'CityCare General Hospital',
            visitAt: now.add(const Duration(hours: 2)),
            helpNeeded: 'OPD companion',
            note: 'a' * 241,
          ),
          nowUtc: now,
        ),
        throwsA(isA<BookingException>()),
      );
    });

    test('validates companion name, rating, eta, and profile', () {
      expect(validateHelperName('  Priya Sharma  '), 'Priya Sharma');
      expect(() => validateHelperName('A'), throwsA(isA<BookingException>()));
      expect(validateRating(5), 5);
      expect(() => validateRating(0), throwsA(isA<BookingException>()));
      expect(() => validateRating(6), throwsA(isA<BookingException>()));
      expect(validateEtaMinutes(20), 20);
      expect(() => validateEtaMinutes(0), throwsA(isA<BookingException>()));
      expect(
        () => validateCompanionProfile(
          name: 'Priya',
          city: 'B',
          languages: 'English',
          bio: 'Too short',
        ),
        throwsA(isA<BookingException>()),
      );
    });
  });
}
