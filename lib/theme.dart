import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// ===== MoviTime Design Tokens — Dark & Light =====

final ValueNotifier<bool> isDarkModeNotifier = ValueNotifier<bool>(true);

bool get isDark => isDarkModeNotifier.value;

void toggleTheme() {
  isDarkModeNotifier.value = !isDarkModeNotifier.value;
}

// Warna dinamis — berubah sesuai mode aktif. TIDAK BOLEH dipakai dengan `const`.
Color get kBgDark => isDark ? const Color(0xFF0E0B0D) : const Color(0xFFFFF8F6);
Color get kSurface => isDark ? const Color(0xFF1C1416) : const Color(0xFFFFFFFF);
Color get kSurfaceAlt => isDark ? const Color(0xFF2A1B1E) : const Color(0xFFF6EAEA);
Color get kCream => isDark ? const Color(0xFFF5EFE6) : const Color(0xFF241A1C);
Color get kMuted => isDark ? const Color(0xFFA6919B) : const Color(0xFF8A7478);
Color get kBg => kBgDark;

// Warna tetap — sama di kedua mode, aman dipakai dengan `const`.
const Color kBurgundy = Color(0xFF7A0F24);
const Color kGold = Color(0xFFFF2D55);
const Color kNavy = kBurgundy;
const Color kNavyLight = kGold;

TextStyle displayFont({double fontSize = 28, Color? color, FontWeight weight = FontWeight.w700}) {
  return GoogleFonts.poppins(fontSize: fontSize, color: color ?? kCream, fontWeight: weight, letterSpacing: 0.2);
}

TextStyle bodyFont({double fontSize = 14, Color? color, FontWeight weight = FontWeight.w400}) {
  return GoogleFonts.poppins(fontSize: fontSize, color: color ?? kCream, fontWeight: weight);
}

ThemeData movitimeTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: kBgDark,
    fontFamily: GoogleFonts.poppins().fontFamily,
    colorScheme: ColorScheme(
      brightness: isDark ? Brightness.dark : Brightness.light,
      primary: kGold,
      onPrimary: kBgDark,
      secondary: kBurgundy,
      onSecondary: kCream,
      surface: kSurface,
      onSurface: kCream,
      error: Colors.red,
      onError: Colors.white,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: kBgDark,
      foregroundColor: kCream,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: GoogleFonts.poppins(fontSize: 20, color: kCream, fontWeight: FontWeight.w700),
    ),
    textTheme: TextTheme(
      bodyMedium: GoogleFonts.poppins(color: kCream),
      bodySmall: GoogleFonts.poppins(color: kMuted),
    ),
  );
}