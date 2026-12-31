import 'package:flutter/material.dart';

class AppTheme {
  // Saung Awan palette: charcoal, warm gold and cream
  static const Color royalBlue = Color(0xFF11100F);
  static const Color cobaltBlue = Color(0xFF3A3022);
  static const Color lightBlueTint = Color(0xFFFFF8EC);
  static const Color blueSubtle = Color(0xFFE9D8B5);

  // Accent: terrace gold
  static const Color goldenAmber = Color(0xFFD6A63A);
  static const Color brightYellow = Color(0xFFE9C46A);
  static const Color warmGoldDark = Color(0xFF9B6B1D);
  static const Color yellowSubtle = Color(0xFFFFF0CE);

  // Neutral & Typography
  static const Color darkNavy = Color(0xFF211B18);
  static const Color slateMuted = Color(0xFF766A5B);
  static const Color slateLight = Color(0xFF9C907F);
  static const Color cardBorder = Color(0xFFE8DCC8);
  static const Color iceBlueScaffold = Color(0xFFF7F0E4);
  static const Color cardBg = Color(0xFFFFFCF6);

  // Status & Utility Colors
  static const Color emeraldGreen = Color(0xFF10B981);
  static const Color roseRed = Color(0xFFEF4444);

  static ThemeData get themeData {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: royalBlue,
        primary: royalBlue,
        onPrimary: Colors.white,
        secondary: goldenAmber,
        onSecondary: darkNavy,
        surface: cardBg,
        onSurface: darkNavy,
      ),
      scaffoldBackgroundColor: iceBlueScaffold,
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: const Color(0xFF11100F),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.2,
        ),
      ),
      cardTheme: CardThemeData(
        color: cardBg,
        elevation: 1.5,
        shadowColor: const Color(0x1AD6A63A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: cardBorder, width: 1),
        ),
        margin: EdgeInsets.zero,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: goldenAmber,
          foregroundColor: darkNavy,
          elevation: 1,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.3,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: royalBlue,
          side: const BorderSide(color: royalBlue, width: 1.2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: Colors.white,
        selectedColor: royalBlue,
        labelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        secondaryLabelStyle: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
        side: const BorderSide(color: cardBorder),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: royalBlue,
        unselectedItemColor: slateLight,
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
        unselectedLabelStyle: TextStyle(fontSize: 11),
        elevation: 8,
      ),
    );
  }
}
