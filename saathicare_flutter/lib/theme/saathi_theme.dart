// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Shared visual palette and typography for SaathiCare.
/// Calm teal, crisp white, and soft coral — warm, readable, and accessible.
class SaathiColors {
  static const Color teal = Color(0xFF0F766E);
  static const Color tealDark = Color(0xFF0B5A54);
  static const Color tealLight = Color(0xFFE6F4F1);
  static const Color tealSoft = Color(0xFFF0F9F7);

  static const Color coral = Color(0xFFEF7460);
  static const Color coralDark = Color(0xFFD45946);
  static const Color coralLight = Color(0xFFFFF0EC);

  static const Color background = Color(0xFFF6FAFA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color ink = Color(0xFF102A2E);
  static const Color inkMuted = Color(0xFF556E72);
  static const Color border = Color(0xFFD7E6E4);

  static const Color success = Color(0xFF15803D);
  static const Color successLight = Color(0xFFDCFCE7);

  static const Color warning = Color(0xFF9A5B04);
  static const Color warningLight = Color(0xFFFFF4DB);
  static const Color warningBorder = Color(0xFFF3D48A);

  static const Color danger = Color(0xFFB42318);
  static const Color dangerLight = Color(0xFFFEE4E2);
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
        letterSpacing: -0.8,
        height: 1.12,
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
        height: 1.45,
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
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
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
        borderSide: const BorderSide(color: SaathiColors.teal, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: SaathiColors.danger),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: SaathiColors.danger, width: 2),
      ),
      labelStyle: const TextStyle(color: SaathiColors.inkMuted),
      hintStyle: TextStyle(color: SaathiColors.inkMuted.withValues(alpha: 0.7)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: SaathiColors.teal,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        textStyle: GoogleFonts.plusJakartaSans(
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: SaathiColors.teal,
        side: const BorderSide(color: SaathiColors.teal, width: 1.5),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        textStyle: GoogleFonts.plusJakartaSans(
          fontSize: 16,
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

