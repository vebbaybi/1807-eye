import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData light() {
    const babyBlue = Color(0xFFB3E5FC); // light baby blue
    const primaryBlue = Color(0xFF2196F3); // main blue

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryBlue,
        primary: primaryBlue,
        secondary: babyBlue,
      ),
      scaffoldBackgroundColor: const Color(0xFFF5FAFF),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFE3F2FD),
        foregroundColor: Color(0xFF0D47A1),
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        margin: const EdgeInsets.all(8),
      ),
      chipTheme: const ChipThemeData(
        backgroundColor: babyBlue,
        selectedColor: primaryBlue,
        secondarySelectedColor: primaryBlue,
        labelStyle: TextStyle(
          color: Color(0xFF0D47A1),
          fontWeight: FontWeight.w500,
        ),
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      ),
      textTheme: const TextTheme(
        titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
        titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        bodyMedium: TextStyle(fontSize: 14),
        labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
    );
  }

  static ThemeData dark() {
    const surfaceDark = Color(0xFF0B1220);
    const primaryDark = Color(0xFF0D47A1); // deep blue
    const accentDark = Color(0xFF64B5F6); // soft baby blue accent

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryDark,
        brightness: Brightness.dark,
        primary: primaryDark,
        secondary: accentDark,
      ),
      scaffoldBackgroundColor: const Color(0xFF050814),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF050814),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: surfaceDark,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        margin: const EdgeInsets.all(8),
      ),
      chipTheme: const ChipThemeData(
        backgroundColor: Color(0xFF102238),
        selectedColor: primaryDark,
        secondarySelectedColor: primaryDark,
        labelStyle: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      ),
      textTheme: const TextTheme(
        titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
        titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        bodyMedium: TextStyle(fontSize: 14),
        labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
    );
  }
}
