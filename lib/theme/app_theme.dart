import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static final ValueNotifier<bool> isDarkMode = ValueNotifier<bool>(true);

  // Dark Colors
  static const Color darkBg = Color(0xFF0C071F);
  static const Color darkBgSecondary = Color(0xFF140D2F);
  static const Color darkCardBg = Color(0xFF1C1142);
  static const Color darkTextPrimary = Color(0xFFF1F5F9);
  static const Color darkTextSecondary = Color(0xFF94A3B8);

  // Light Colors
  static const Color lightBg = Color(0xFFF8FAFC);
  static const Color lightBgSecondary = Color(0xFFF1F5F9);
  static const Color lightCardBg = Color(0xFFFFFFFF);
  static const Color lightTextPrimary = Color(0xFF0F172A);
  static const Color lightTextSecondary = Color(0xFF475569);

  // Dynamic colors depending on active theme
  static Color get bgColor => isDarkMode.value ? darkBg : lightBg;
  static Color get bgColorSecondary => isDarkMode.value ? darkBgSecondary : lightBgSecondary;
  static Color get cardBg => isDarkMode.value ? darkCardBg : lightCardBg;
  static Color get codeBg => isDarkMode.value ? const Color(0xFF0F172A) : const Color(0xFFE2E8F0);
  static Color get textPrimary => isDarkMode.value ? darkTextPrimary : lightTextPrimary;
  static Color get textSecondary => isDarkMode.value ? darkTextSecondary : lightTextSecondary;

  static Color get neonCyan => isDarkMode.value ? const Color(0xFF00F2FE) : const Color(0xFF0891B2); // Cyan 600
  static Color get neonPurple => isDarkMode.value ? const Color(0xFFD500F9) : const Color(0xFF9333EA); // Purple 600
  static Color get neonOrange => isDarkMode.value ? const Color(0xFFFFA800) : const Color(0xFFD97706); // Amber 600
  static Color get electricBlue => isDarkMode.value ? const Color(0xFF4FACFE) : const Color(0xFF2563EB); // Blue 600
  static Color get neonGreen => isDarkMode.value ? const Color(0xFF00E676) : const Color(0xFF16A34A); // Green 600

  static LinearGradient get backgroundGradient => LinearGradient(
        colors: isDarkMode.value
            ? [darkBgSecondary, darkBg]
            : [lightBgSecondary, lightBg],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );

  static ThemeData get themeData {
    final mode = isDarkMode.value;
    return mode ? _darkTheme : _lightTheme;
  }

  static final ThemeData _darkTheme = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: darkBg,
    cardColor: darkCardBg,
    colorScheme: ColorScheme.dark(
      primary: Color(0xFF00F2FE),
      secondary: Color(0xFFD500F9),
      surface: darkCardBg,
    ),
    textTheme: TextTheme(
      displayLarge: GoogleFonts.outfit(
        fontSize: 48,
        fontWeight: FontWeight.bold,
        color: darkTextPrimary,
        letterSpacing: -1.0,
      ),
      displayMedium: GoogleFonts.outfit(
        fontSize: 36,
        fontWeight: FontWeight.bold,
        color: darkTextPrimary,
      ),
      headlineMedium: GoogleFonts.outfit(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: darkTextPrimary,
      ),
      bodyLarge: GoogleFonts.outfit(
        fontSize: 18,
        fontWeight: FontWeight.normal,
        color: darkTextPrimary,
        height: 1.5,
      ),
      bodyMedium: GoogleFonts.outfit(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: darkTextSecondary,
        height: 1.5,
      ),
    ),
  );

  static final ThemeData _lightTheme = ThemeData.light().copyWith(
    scaffoldBackgroundColor: lightBg,
    cardColor: lightCardBg,
    colorScheme: ColorScheme.light(
      primary: Color(0xFF0891B2),
      secondary: Color(0xFF9333EA),
      surface: lightCardBg,
    ),
    textTheme: TextTheme(
      displayLarge: GoogleFonts.outfit(
        fontSize: 48,
        fontWeight: FontWeight.bold,
        color: lightTextPrimary,
        letterSpacing: -1.0,
      ),
      displayMedium: GoogleFonts.outfit(
        fontSize: 36,
        fontWeight: FontWeight.bold,
        color: lightTextPrimary,
      ),
      headlineMedium: GoogleFonts.outfit(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: lightTextPrimary,
      ),
      bodyLarge: GoogleFonts.outfit(
        fontSize: 18,
        fontWeight: FontWeight.normal,
        color: lightTextPrimary,
        height: 1.5,
      ),
      bodyMedium: GoogleFonts.outfit(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: lightTextSecondary,
        height: 1.5,
      ),
    ),
  );
}
