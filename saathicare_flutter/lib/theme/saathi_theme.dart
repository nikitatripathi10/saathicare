// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:saathicare_client/saathicare_client.dart';

/// Design tokens inspired by modern SaaS bento dashboards (Kite / Responsive Admin Panel):
/// crisp hairline borders, calm teal primary, warm coral accent, and distinct category tints.
class SaathiColors {
  static const Color teal = Color(0xFF0F766E);
  static const Color tealMid = Color(0xFF14988D);
  static const Color tealDark = Color(0xFF0A4F4A);
  static const Color tealLight = Color(0xFFE5F4F1);
  static const Color tealSoft = Color(0xFFF0FAF8);

  static const Color coral = Color(0xFFEF6E59);
  static const Color coralDark = Color(0xFFC84936);
  static const Color coralLight = Color(0xFFFFF1ED);

  static const Color background = Color(0xFFF4F8F8);
  static const Color sidebar = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceAlt = Color(0xFFF9FCFC);

  static const Color ink = Color(0xFF0D2528);
  static const Color inkMuted = Color(0xFF536D72);
  static const Color inkSubtle = Color(0xFF7B9398);
  static const Color border = Color(0xFFDCE8E6);
  static const Color borderStrong = Color(0xFFB5D3CE);

  static const Color success = Color(0xFF15803D);
  static const Color successLight = Color(0xFFDCFCE7);

  static const Color warning = Color(0xFF9A5B04);
  static const Color warningLight = Color(0xFFFFF4DB);

  static const Color danger = Color(0xFFB42318);
  static const Color dangerLight = Color(0xFFFEE4E2);
}

/// Visual & domain metadata for each [ServiceCategory].
class CategoryMeta {
  const CategoryMeta({
    required this.category,
    required this.label,
    required this.shortLabel,
    required this.tagline,
    required this.icon,
    required this.color,
    required this.tint,
    required this.locationLabel,
    required this.locationHint,
    required this.locationSuggestions,
    required this.helpSuggestions,
    required this.stepLabels,
  });

  final ServiceCategory category;
  final String label;
  final String shortLabel;
  final String tagline;
  final IconData icon;
  final Color color;
  final Color tint;
  final String locationLabel;
  final String locationHint;
  final List<String> locationSuggestions;
  final List<String> helpSuggestions;
  final List<String> stepLabels;
}

const List<CategoryMeta> kServiceCategories = [
  CategoryMeta(
    category: ServiceCategory.hospital,
    label: 'Hospital Visit',
    shortLabel: 'Hospital',
    tagline: 'OPD check-in, queues, wheelchair support, and lab guidance.',
    icon: Icons.local_hospital_rounded,
    color: Color(0xFF0F766E),
    tint: Color(0xFFE5F4F1),
    locationLabel: 'Hospital or clinic name',
    locationHint: 'e.g. CityCare General Hospital',
    locationSuggestions: [
      'CityCare General Hospital',
      'Lotus Multi-Speciality Hospital',
      'Sunrise Heart Institute',
    ],
    helpSuggestions: [
      'Registration & queue support',
      'Wheelchair assistance',
      'Lab & diagnostics guide',
      'Full OPD companion',
      'Pharmacy pickup help',
    ],
    stepLabels: [
      'Requested',
      'Accepted',
      'Reached',
      'In queue',
      'With doctor',
      'Done',
    ],
  ),
  CategoryMeta(
    category: ServiceCategory.bank,
    label: 'Bank & Errands',
    shortLabel: 'Bank & Govt',
    tagline: 'Passbook updates, pension KYC, forms, and counter queues.',
    icon: Icons.account_balance_rounded,
    color: Color(0xFF3730A3),
    tint: Color(0xFFEEF2FF),
    locationLabel: 'Bank or office name',
    locationHint: 'e.g. National Bank Main Branch',
    locationSuggestions: [
      'National Bank Main Branch',
      'Central Post Office',
      'Civic Service Centre',
    ],
    helpSuggestions: [
      'Pension & KYC paperwork',
      'Passbook & counter support',
      'Queue & token assistance',
      'Document photocopy & filing',
    ],
    stepLabels: [
      'Requested',
      'Accepted',
      'At branch',
      'In queue',
      'Paperwork',
      'Done',
    ],
  ),
  CategoryMeta(
    category: ServiceCategory.groceries,
    label: 'Medicine & Groceries',
    shortLabel: 'Essentials',
    tagline: 'Prescription runs, fresh groceries, and doorstep handover.',
    icon: Icons.shopping_bag_rounded,
    color: Color(0xFF047857),
    tint: Color(0xFFECFDF5),
    locationLabel: 'Store or pharmacy area',
    locationHint: 'e.g. Wellness Pharmacy, Indiranagar',
    locationSuggestions: [
      'Wellness Pharmacy',
      'Fresh Basket Supermarket',
      'Neighbourhood Market',
    ],
    helpSuggestions: [
      'Prescription pickup & drop',
      'Monthly grocery run',
      'Fresh produce & dairy',
      'Assisted shopping trip',
    ],
    stepLabels: [
      'Requested',
      'Accepted',
      'At store',
      'Shopping',
      'On the way',
      'Delivered',
    ],
  ),
  CategoryMeta(
    category: ServiceCategory.travel,
    label: 'Airport & Station',
    shortLabel: 'Travel',
    tagline: 'Safe terminal meetups, luggage assistance, and gate escort.',
    icon: Icons.flight_takeoff_rounded,
    color: Color(0xFF0369A1),
    tint: Color(0xFFE0F2FE),
    locationLabel: 'Airport or station name',
    locationHint: 'e.g. Terminal 1 Departures',
    locationSuggestions: [
      'Airport Terminal 1',
      'Central Railway Station',
      'Intercity Bus Terminal',
    ],
    helpSuggestions: [
      'Departure check-in escort',
      'Arrival gate meetup',
      'Luggage & trolley support',
      'Platform navigation help',
    ],
    stepLabels: [
      'Requested',
      'Accepted',
      'At terminal',
      'Check-in',
      'Escorting',
      'Arrived',
    ],
  ),
  CategoryMeta(
    category: ServiceCategory.techHelp,
    label: 'Home & Tech Help',
    shortLabel: 'Tech Help',
    tagline: 'Smartphone setup, video calls, Wi-Fi help, and utility bills.',
    icon: Icons.devices_rounded,
    color: Color(0xFF6D28D9),
    tint: Color(0xFFF5F3FF),
    locationLabel: 'Home area / locality',
    locationHint: 'e.g. Green Park Sector 4',
    locationSuggestions: [
      'Green Park Residence',
      'Maple Residency',
      'Lakeview Apartments',
    ],
    helpSuggestions: [
      'Smartphone & WhatsApp setup',
      'Video call setup for family',
      'Wi-Fi & smart TV help',
      'Online bill & app guidance',
    ],
    stepLabels: [
      'Requested',
      'Accepted',
      'Arrived',
      'Checking setup',
      'Helping',
      'Done',
    ],
  ),
  CategoryMeta(
    category: ServiceCategory.checkin,
    label: 'Wellness Check-in',
    shortLabel: 'Check-in',
    tagline: 'Friendly home visit, evening walk, meal check, and reassurance.',
    icon: Icons.favorite_rounded,
    color: Color(0xFFC84936),
    tint: Color(0xFFFFF1ED),
    locationLabel: 'Home area / locality',
    locationHint: 'e.g. Palm Grove Colony',
    locationSuggestions: [
      'Palm Grove Colony',
      'Senior Living Wing B',
      'Silver Oak Residency',
    ],
    helpSuggestions: [
      'Friendly home check-in visit',
      'Evening park walk companion',
      'Meal & routine check',
      'Reading & conversation hour',
    ],
    stepLabels: [
      'Requested',
      'Accepted',
      'Arrived',
      'Checking in',
      'Spending time',
      'Done',
    ],
  ),
];

CategoryMeta categoryMetaFor(ServiceCategory category) {
  return kServiceCategories.firstWhere(
    (m) => m.category == category,
    orElse: () => kServiceCategories.first,
  );
}

ThemeData buildSaathiTheme() {
  final baseText = GoogleFonts.plusJakartaSansTextTheme();

  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: SaathiColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: SaathiColors.teal,
      primary: SaathiColors.teal,
      secondary: SaathiColors.coral,
      surface: SaathiColors.surface,
      error: SaathiColors.danger,
      brightness: Brightness.light,
    ),
    textTheme: baseText.copyWith(
      displaySmall: baseText.displaySmall?.copyWith(
        color: SaathiColors.ink,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.9,
        height: 1.08,
      ),
      headlineMedium: baseText.headlineMedium?.copyWith(
        color: SaathiColors.ink,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.5,
      ),
      headlineSmall: baseText.headlineSmall?.copyWith(
        color: SaathiColors.ink,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
      ),
      titleLarge: baseText.titleLarge?.copyWith(
        color: SaathiColors.ink,
        fontWeight: FontWeight.w700,
      ),
      titleMedium: baseText.titleMedium?.copyWith(
        color: SaathiColors.ink,
        fontWeight: FontWeight.w700,
      ),
      bodyLarge: baseText.bodyLarge?.copyWith(
        color: SaathiColors.ink,
        height: 1.5,
      ),
      bodyMedium: baseText.bodyMedium?.copyWith(
        color: SaathiColors.inkMuted,
        height: 1.46,
      ),
    ),
    cardTheme: CardThemeData(
      color: SaathiColors.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: SaathiColors.border),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: SaathiColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: SaathiColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: SaathiColors.teal, width: 1.8),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: SaathiColors.danger),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: SaathiColors.danger, width: 1.8),
      ),
      labelStyle: const TextStyle(color: SaathiColors.inkMuted, fontSize: 13.5),
      hintStyle: TextStyle(
        color: SaathiColors.inkMuted.withValues(alpha: 0.65),
        fontSize: 13.5,
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: SaathiColors.teal,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: GoogleFonts.plusJakartaSans(
          fontSize: 14.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: SaathiColors.ink,
        side: const BorderSide(color: SaathiColors.borderStrong, width: 1.2),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: GoogleFonts.plusJakartaSans(
          fontSize: 14.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );
}
