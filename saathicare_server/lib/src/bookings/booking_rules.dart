import 'dart:math';

import '../generated/protocol.dart';

/// Ordered list of all booking lifecycle statuses.
/// Progression is strictly forward-only, one step at a time.
const List<BookingStatus> kBookingStatusOrder = [
  BookingStatus.requested,
  BookingStatus.accepted,
  BookingStatus.reached,
  BookingStatus.inQueue,
  BookingStatus.withDoctor,
  BookingStatus.done,
];

/// Returns the human-friendly label for a [BookingStatus].
String bookingStatusLabel(BookingStatus status) {
  switch (status) {
    case BookingStatus.requested:
      return 'Requested';
    case BookingStatus.accepted:
      return 'Accepted';
    case BookingStatus.reached:
      return 'Reached';
    case BookingStatus.inQueue:
      return 'In queue';
    case BookingStatus.withDoctor:
      return 'With doctor';
    case BookingStatus.done:
      return 'Done';
  }
}

/// Returns the exact next allowed status, or `null` if [status] is already done.
BookingStatus? nextBookingStatus(BookingStatus status) {
  final idx = kBookingStatusOrder.indexOf(status);
  if (idx < 0 || idx >= kBookingStatusOrder.length - 1) return null;
  return kBookingStatusOrder[idx + 1];
}

/// Unambiguous 32-character alphabet (omits 0, O, 1, I to prevent misreading).
const String _kCodeAlphabet = '23456789ABCDEFGHJKLMNPQRSTUVWXYZ';

/// Generates a hard-to-guess booking code like `SC-7K4M-9P2X`.
/// Uses [Random.secure()] with 8 random chars from 32 symbols (~1.1 trillion combos).
String generateBookingCode([Random? random]) {
  final rng = random ?? Random.secure();
  String block(int length) => List.generate(
    length,
    (_) => _kCodeAlphabet[rng.nextInt(_kCodeAlphabet.length)],
  ).join();
  return 'SC-${block(4)}-${block(4)}';
}

/// Normalizes a user-entered tracking code for lookup.
String normalizeBookingCode(String raw) {
  final compact = raw.trim().toUpperCase().replaceAll(RegExp(r'\s+'), '');
  return compact;
}

final RegExp _kNamePattern = RegExp(r"^[A-Za-z][A-Za-z\s'\-]{1,39}$");

/// Validates and sanitizes a [CreateBookingRequest].
/// Throws [BookingException] with `errorCode: 'validation_error'` on invalid input.
CreateBookingRequest validateCreateRequest(
  CreateBookingRequest request, {
  DateTime? nowUtc,
}) {
  final now = (nowUtc ?? DateTime.now()).toUtc();
  final firstName = request.patientFirstName.trim().replaceAll(
    RegExp(r'\s+'),
    ' ',
  );
  final hospital = request.hospital.trim().replaceAll(RegExp(r'\s+'), ' ');
  final helpNeeded = request.helpNeeded.trim().replaceAll(RegExp(r'\s+'), ' ');
  final rawNote = request.note?.trim();
  final note = (rawNote == null || rawNote.isEmpty) ? null : rawNote;
  final visitAtUtc = request.visitAt.toUtc();

  if (firstName.length < 2 || firstName.length > 40) {
    throw BookingException(
      message: 'Patient first name must be between 2 and 40 characters.',
      errorCode: 'validation_error',
    );
  }
  if (!_kNamePattern.hasMatch(firstName)) {
    throw BookingException(
      message:
          'Patient first name can only contain letters, spaces, hyphens, or apostrophes.',
      errorCode: 'validation_error',
    );
  }
  if (hospital.length < 3 || hospital.length > 100) {
    throw BookingException(
      message: 'Hospital name must be between 3 and 100 characters.',
      errorCode: 'validation_error',
    );
  }
  if (helpNeeded.length < 3 || helpNeeded.length > 80) {
    throw BookingException(
      message: 'Help needed must be between 3 and 80 characters.',
      errorCode: 'validation_error',
    );
  }
  if (note != null && note.length > 240) {
    throw BookingException(
      message: 'Note must be 240 characters or fewer.',
      errorCode: 'validation_error',
    );
  }
  // Allow 15 minutes in the past to tolerate clock skew and quick live demos.
  if (visitAtUtc.isBefore(now.subtract(const Duration(minutes: 15)))) {
    throw BookingException(
      message: 'Visit date and time cannot be in the past.',
      errorCode: 'validation_error',
    );
  }
  if (visitAtUtc.isAfter(now.add(const Duration(days: 365)))) {
    throw BookingException(
      message: 'Visit date must be within the next 12 months.',
      errorCode: 'validation_error',
    );
  }

  return CreateBookingRequest(
    patientFirstName: firstName,
    hospital: hospital,
    visitAt: visitAtUtc,
    helpNeeded: helpNeeded,
    note: note,
  );
}

/// Validates and sanitizes a helper name.
String validateHelperName(String raw) {
  final name = raw.trim().replaceAll(RegExp(r'\s+'), ' ');
  if (name.length < 2 || name.length > 40) {
    throw BookingException(
      message: 'Helper name must be between 2 and 40 characters.',
      errorCode: 'validation_error',
    );
  }
  if (!_kNamePattern.hasMatch(name)) {
    throw BookingException(
      message:
          'Helper name can only contain letters, spaces, hyphens, or apostrophes.',
      errorCode: 'validation_error',
    );
  }
  return name;
}

/// Projects a [Booking] into a privacy-safe [OpenBooking] for the Helper Dashboard.
OpenBooking toOpenBooking(Booking booking) {
  final id = booking.id;
  if (id == null) {
    throw StateError('Booking must be persisted before converting to OpenBooking');
  }
  return OpenBooking(
    id: id,
    hospital: booking.hospital,
    visitAt: booking.visitAt,
    helpNeeded: booking.helpNeeded,
    status: booking.status,
  );
}

/// Projects a [Booking] into a privacy-safe [HelperJob] without code, name, or note.
HelperJob toHelperJob(Booking booking) {
  final id = booking.id;
  if (id == null) {
    throw StateError('Booking must be persisted before converting to HelperJob');
  }
  return HelperJob(
    id: id,
    hospital: booking.hospital,
    visitAt: booking.visitAt,
    helpNeeded: booking.helpNeeded,
    status: booking.status,
    helperName: booking.helperName,
    createdAt: booking.createdAt,
    acceptedAt: booking.acceptedAt,
    reachedAt: booking.reachedAt,
    inQueueAt: booking.inQueueAt,
    withDoctorAt: booking.withDoctorAt,
    doneAt: booking.doneAt,
    updatedAt: booking.updatedAt,
  );
}

