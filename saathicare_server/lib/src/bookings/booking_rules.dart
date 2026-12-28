import 'dart:math';

import '../generated/protocol.dart';

/// Ordered list of active booking lifecycle statuses.
/// Progression is strictly forward-only, one step at a time.
const List<BookingStatus> kBookingStatusOrder = [
  BookingStatus.requested,
  BookingStatus.accepted,
  BookingStatus.reached,
  BookingStatus.inQueue,
  BookingStatus.withDoctor,
  BookingStatus.done,
];

/// Returns the default human-friendly label for a [BookingStatus].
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
    case BookingStatus.cancelled:
      return 'Cancelled';
  }
}

/// Returns the human-friendly label for a [ServiceCategory].
String serviceCategoryLabel(ServiceCategory category) {
  switch (category) {
    case ServiceCategory.hospital:
      return 'Hospital Visit';
    case ServiceCategory.bank:
      return 'Bank & Errands';
    case ServiceCategory.groceries:
      return 'Medicine & Groceries';
    case ServiceCategory.travel:
      return 'Airport & Station';
    case ServiceCategory.techHelp:
      return 'Home & Tech Help';
    case ServiceCategory.checkin:
      return 'Wellness Check-in';
  }
}

/// Returns the exact next allowed status, or `null` if [status] is terminal.
BookingStatus? nextBookingStatus(BookingStatus status) {
  if (status == BookingStatus.cancelled) return null;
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
  return raw.trim().toUpperCase().replaceAll(RegExp(r'\s+'), '');
}

/// Masks a private booking code (e.g. `SC-7K4M-9P2X` -> `SC-••••-9P2X`) for admin logs.
String maskBookingCode(String code) {
  final parts = code.split('-');
  if (parts.length == 3) {
    return '${parts[0]}-••••-${parts[2]}';
  }
  if (code.length <= 4) return '••••';
  return '••••${code.substring(code.length - 4)}';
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
      message: 'First name must be between 2 and 40 characters.',
      errorCode: 'validation_error',
    );
  }
  if (!_kNamePattern.hasMatch(firstName)) {
    throw BookingException(
      message:
          'First name can only contain letters, spaces, hyphens, or apostrophes.',
      errorCode: 'validation_error',
    );
  }
  if (hospital.length < 3 || hospital.length > 100) {
    throw BookingException(
      message: 'Location name must be between 3 and 100 characters.',
      errorCode: 'validation_error',
    );
  }
  if (helpNeeded.length < 3 || helpNeeded.length > 80) {
    throw BookingException(
      message: 'Assistance details must be between 3 and 80 characters.',
      errorCode: 'validation_error',
    );
  }
  if (note != null && note.length > 240) {
    throw BookingException(
      message: 'Note must be 240 characters or fewer.',
      errorCode: 'validation_error',
    );
  }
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
    category: request.category,
    urgency: request.urgency,
  );
}

/// Validates and sanitizes a companion name.
String validateHelperName(String raw) {
  final name = raw.trim().replaceAll(RegExp(r'\s+'), ' ');
  if (name.length < 2 || name.length > 40) {
    throw BookingException(
      message: 'Companion name must be between 2 and 40 characters.',
      errorCode: 'validation_error',
    );
  }
  if (!_kNamePattern.hasMatch(name)) {
    throw BookingException(
      message:
          'Companion name can only contain letters, spaces, hyphens, or apostrophes.',
      errorCode: 'validation_error',
    );
  }
  return name;
}

/// Validates a live care-log message.
String validateUpdateMessage(String raw) {
  final msg = raw.trim().replaceAll(RegExp(r'\s+'), ' ');
  if (msg.length < 2 || msg.length > 200) {
    throw BookingException(
      message: 'Update message must be between 2 and 200 characters.',
      errorCode: 'validation_error',
    );
  }
  return msg;
}

/// Validates a 1-5 star rating.
int validateRating(int rating) {
  if (rating < 1 || rating > 5) {
    throw BookingException(
      message: 'Rating must be between 1 and 5 stars.',
      errorCode: 'validation_error',
    );
  }
  return rating;
}

/// Validates ETA in minutes.
int validateEtaMinutes(int minutes) {
  if (minutes < 1 || minutes > 240) {
    throw BookingException(
      message: 'ETA must be between 1 and 240 minutes.',
      errorCode: 'validation_error',
    );
  }
  return minutes;
}

/// Validates companion registration fields.
({String name, String city, String languages, String bio})
validateCompanionProfile({
  required String name,
  required String city,
  required String languages,
  required String bio,
}) {
  final cleanName = validateHelperName(name);
  final cleanCity = city.trim().replaceAll(RegExp(r'\s+'), ' ');
  final cleanLanguages = languages.trim().replaceAll(RegExp(r'\s+'), ' ');
  final cleanBio = bio.trim().replaceAll(RegExp(r'\s+'), ' ');

  if (cleanCity.length < 2 || cleanCity.length > 60) {
    throw BookingException(
      message: 'City must be between 2 and 60 characters.',
      errorCode: 'validation_error',
    );
  }
  if (cleanLanguages.length < 2 || cleanLanguages.length > 80) {
    throw BookingException(
      message: 'Languages must be between 2 and 80 characters.',
      errorCode: 'validation_error',
    );
  }
  if (cleanBio.length < 10 || cleanBio.length > 240) {
    throw BookingException(
      message: 'Bio must be between 10 and 240 characters.',
      errorCode: 'validation_error',
    );
  }
  return (
    name: cleanName,
    city: cleanCity,
    languages: cleanLanguages,
    bio: cleanBio,
  );
}

/// Projects a [Booking] into a privacy-safe [OpenBooking] for the Companion Portal.
OpenBooking toOpenBooking(Booking booking) {
  final id = booking.id;
  if (id == null) {
    throw StateError('Booking must be persisted before converting to OpenBooking');
  }
  return OpenBooking(
    id: id,
    category: booking.category,
    urgency: booking.urgency,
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
    category: booking.category,
    urgency: booking.urgency,
    hospital: booking.hospital,
    visitAt: booking.visitAt,
    helpNeeded: booking.helpNeeded,
    status: booking.status,
    helperName: booking.helperName,
    estimatedMinutes: booking.estimatedMinutes,
    sosTriggered: booking.sosTriggered,
    sosNote: booking.sosNote,
    createdAt: booking.createdAt,
    acceptedAt: booking.acceptedAt,
    reachedAt: booking.reachedAt,
    inQueueAt: booking.inQueueAt,
    withDoctorAt: booking.withDoctorAt,
    doneAt: booking.doneAt,
    cancelledAt: booking.cancelledAt,
    updatedAt: booking.updatedAt,
  );
}

/// Projects a [Booking] into a masked [AdminBookingSummary].
AdminBookingSummary toAdminSummary(Booking booking) {
  final id = booking.id;
  if (id == null) {
    throw StateError('Booking must be persisted before converting to AdminBookingSummary');
  }
  return AdminBookingSummary(
    id: id,
    maskedCode: maskBookingCode(booking.code),
    category: booking.category,
    urgency: booking.urgency,
    hospital: booking.hospital,
    visitAt: booking.visitAt,
    helpNeeded: booking.helpNeeded,
    helperName: booking.helperName,
    status: booking.status,
    sosTriggered: booking.sosTriggered,
    sosNote: booking.sosNote,
    rating: booking.rating,
    createdAt: booking.createdAt,
    updatedAt: booking.updatedAt,
  );
}
