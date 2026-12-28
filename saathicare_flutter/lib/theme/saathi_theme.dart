// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:saathicare_client/saathicare_client.dart';

/// Editorial healthcare design tokens inspired by Papa.com, Oscar Health,
/// Summer Health, Carbon Health, and modern bento dashboards:
/// - Warm ivory parchment canvas (`#FAF9F5`) replacing cold clinical grey
/// - Deep botanical forest-teal anchor (`#0D3330`) for authority & contrast
/// - Calm emerald-teal primary (`#0F766E`) and warm terracotta coral (`#E66852`)
/// - Expressive `Fraunces` serif display headlines paired with crisp `Plus Jakarta Sans` UI
class SaathiColors {
  // Primary botanical & emerald teals
  static const Color teal = Color(0xFF0F766E);
  static const Color tealMid = Color(0xFF14988D);
  static const Color tealDark = Color(0xFF0D3330);
  static const Color forestDeep = Color(0xFF092422);
  static const Color tealLight = Color(0xFFE5F3F0);
  static const Color tealSoft = Color(0xFFF0F8F6);

  // Warm coral / terracotta accent
  static const Color coral = Color(0xFFE66852);
  static const Color coralDark = Color(0xFFC54A35);
  static const Color coralLight = Color(0xFFFFEFEA);

  // Warm editorial surfaces
  static const Color background = Color(0xFFFAF9F5);
  static const Color cream = Color(0xFFF3EFE6);
  static const Color sidebar = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceAlt = Color(0xFFF7F6F1);

  // Crisp readable inks
  static const Color ink = Color(0xFF0F2624);
  static const Color inkMuted = Color(0xFF526664);
  static const Color inkSubtle = Color(0xFF7B8E8C);
  static const Color border = Color(0xFFE6E2D8);
  static const Color borderStrong = Color(0xFFCBC5B7);

  // Semantic colors
  static const Color success = Color(0xFF047857);
  static const Color successLight = Color(0xFFDCFCE7);

  static const Color warning = Color(0xFF9A5B04);
  static const Color warningLight = Color(0xFFFEF3C7);

  static const Color danger = Color(0xFFB42318);
  static const Color dangerLight = Color(0xFFFEE4E2);
}

/// Editorial serif display helper using Google Fonts `Fraunces`.
TextStyle editorialHeading({
  double size = 40,
  FontWeight weight = FontWeight.w600,
  Color color = SaathiColors.ink,
  double height = 1.08,
  double letterSpacing = -0.8,
}) {
  return GoogleFonts.fraunces(
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
  );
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
    required this.typicalDuration,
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
  final String typicalDuration;
}

const List<CategoryMeta> kServiceCategories = [
  CategoryMeta(
    category: ServiceCategory.hospital,
    label: 'Hospital Visit',
    shortLabel: 'Hospital',
    tagline: 'OPD check-in, queues, wheelchair support, and lab guidance.',
    icon: Icons.local_hospital_rounded,
    color: Color(0xFF0F766E),
    tint: Color(0xFFE5F3F0),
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
    typicalDuration: '2–4 hrs',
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
    typicalDuration: '1–2 hrs',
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
    typicalDuration: '45–90 min',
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
    typicalDuration: '1–3 hrs',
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
    typicalDuration: '60–90 min',
  ),
  CategoryMeta(
    category: ServiceCategory.checkin,
    label: 'Wellness Check-in',
    shortLabel: 'Check-in',
    tagline: 'Friendly home visit, evening walk, meal check, and reassurance.',
    icon: Icons.favorite_rounded,
    color: Color(0xFFC54A35),
    tint: Color(0xFFFFEFEA),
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
    typicalDuration: '1–2 hrs',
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
      displaySmall: GoogleFonts.fraunces(
        fontSize: 38,
        fontWeight: FontWeight.w600,
        color: SaathiColors.ink,
        letterSpacing: -0.9,
        height: 1.08,
      ),
      headlineMedium: GoogleFonts.fraunces(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: SaathiColors.ink,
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
        height: 1.52,
      ),
      bodyMedium: baseText.bodyMedium?.copyWith(
        color: SaathiColors.inkMuted,
        height: 1.48,
      ),
    ),
    cardTheme: CardThemeData(
      color: SaathiColors.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: const BorderSide(color: SaathiColors.border),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: SaathiColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: SaathiColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: SaathiColors.tealDark, width: 1.8),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: SaathiColors.danger),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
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
        backgroundColor: SaathiColors.tealDark,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: const StadiumBorder(),
        textStyle: GoogleFonts.plusJakartaSans(
          fontSize: 14.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: SaathiColors.tealDark,
        side: const BorderSide(color: SaathiColors.borderStrong, width: 1.3),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
        shape: const StadiumBorder(),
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
