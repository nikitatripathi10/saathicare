import 'package:saathicare_server/src/bookings/booking_rules.dart';
import 'package:saathicare_server/src/generated/protocol.dart';
import 'package:test/test.dart';

void main() {
  group('generateBookingCode', () {
    test('matches SC-XXXX-XXXX format with unambiguous characters', () {
      final regex = RegExp(r'^SC-[2-9A-HJ-NP-Z]{4}-[2-9A-HJ-NP-Z]{4}$');
      final codes = List.generate(200, (_) => generateBookingCode());

      for (final code in codes) {
        expect(regex.hasMatch(code), isTrue, reason: 'Invalid code: $code');
      }
      // 200 random codes from 1.1T possibilities should all be unique.
      expect(codes.toSet().length, 200);
    });
  });

  group('status order rules', () {
    test('advances strictly one step at a time', () {
      expect(nextBookingStatus(BookingStatus.requested), BookingStatus.accepted);
      expect(nextBookingStatus(BookingStatus.accepted), BookingStatus.reached);
      expect(nextBookingStatus(BookingStatus.reached), BookingStatus.inQueue);
      expect(nextBookingStatus(BookingStatus.inQueue), BookingStatus.withDoctor);
      expect(nextBookingStatus(BookingStatus.withDoctor), BookingStatus.done);
      expect(nextBookingStatus(BookingStatus.done), isNull);
    });
  });

  group('input validation', () {
    final now = DateTime.utc(2026, 12, 26, 12, 0);

    test('accepts and trims valid request', () {
      final clean = validateCreateRequest(
        CreateBookingRequest(
          patientFirstName: '  Ramesh  ',
          hospital: '  CityCare General Hospital  ',
          visitAt: now.add(const Duration(hours: 2)),
          helpNeeded: '  Wheelchair assistance  ',
          note: '   Meet at Gate 2   ',
        ),
        nowUtc: now,
      );

      expect(clean.patientFirstName, 'Ramesh');
      expect(clean.hospital, 'CityCare General Hospital');
      expect(clean.helpNeeded, 'Wheelchair assistance');
      expect(clean.note, 'Meet at Gate 2');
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

    test('validates helper name', () {
      expect(validateHelperName('  Priya Sharma  '), 'Priya Sharma');
      expect(() => validateHelperName('A'), throwsA(isA<BookingException>()));
      expect(
        () => validateHelperName('Helper 99'),
        throwsA(isA<BookingException>()),
      );
    });
  });
}

