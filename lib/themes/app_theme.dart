import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData light() {
    const primary = Color(0xFFFFFFFF);
    const secondary = Color(0xFFF4F4F5);
    const accent = Color(0xFF10B981);
    const textMain = Color(0xFF18181B);
    const textMuted = Color(0xFF71717A);

    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: primary,
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: accent,
        onPrimary: Colors.white,
        secondary: secondary,
        onSecondary: textMain,
        error: Colors.red,
        onError: Colors.white,
        surface: primary,
        onSurface: textMain,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: primary,
        foregroundColor: textMain,
        elevation: 0,
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: secondary,
        border: OutlineInputBorder(),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: Colors.white,
        ),
      ),
      textTheme: const TextTheme(
        bodyMedium: TextStyle(color: textMain),
        bodySmall: TextStyle(color: textMuted),
      ),
    );
  }

  static ThemeData dark() {
    const primary = Color(0xFF18181B);
    const secondary = Color(0xFF27272A);
    const accent = Color(0xFF34D399);
    const textMain = Color(0xFFF4F4F5);
    const textMuted = Color(0xFFA1A1AA);

    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: primary,
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: accent,
        onPrimary: Colors.black,
        secondary: secondary,
        onSecondary: textMain,
        error: Colors.red,
        onError: Colors.white,
        surface: primary,
        onSurface: textMain,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: primary,
        foregroundColor: textMain,
        elevation: 0,
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: secondary,
        border: OutlineInputBorder(),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: Colors.black,
        ),
      ),
      textTheme: const TextTheme(
        bodyMedium: TextStyle(color: textMain),
        bodySmall: TextStyle(color: textMuted),
      ),
    );
  }
}
