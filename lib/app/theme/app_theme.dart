import 'package:flutter/material.dart';

class AppTheme {
  // =======================
  // LIGHT THEME
  // =======================
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    brightness: Brightness.light,

    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.deepPurple,
    ),

    // ✔ Correct (Flutter 3.38+) - CardThemeData
    cardTheme: const CardThemeData(
      elevation: 2,
      margin: EdgeInsets.all(8),
      clipBehavior: Clip.antiAlias,
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      foregroundColor: Colors.black,
      centerTitle: true,
    ),

    textTheme: const TextTheme(
      bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      bodyMedium: TextStyle(fontSize: 14),
    ),
  );

  // =======================
  // DARK THEME
  // =======================
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,

    brightness: Brightness.dark,

    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.deepPurple,
      brightness: Brightness.dark,
    ),

    // ✔ Correct Dark Theme Card Settings
    cardTheme: const CardThemeData(
      elevation: 1,
      color: Color(0xFF1E1E1E),
      margin: EdgeInsets.all(8),
      clipBehavior: Clip.antiAlias,
      surfaceTintColor: Colors.transparent,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1E1E1E),
      elevation: 0,
      foregroundColor: Colors.white,
      centerTitle: true,
    ),

    textTheme: const TextTheme(
      bodyLarge: TextStyle(fontSize: 16, color: Colors.white),
      bodyMedium: TextStyle(fontSize: 14, color: Colors.white70),
    ),
  );

  static Color? get primaryColor => null;
}
