import "package:flutter/material.dart"; // ignore: deprecated_member_use

class AppTheme {
  static const seed = Color(0xFF8B3A1A);
  static const saffron = Color(0xFFE07A2F);
  static const maroon = Color(0xFF6D1B1B);
  static const cream = Color(0xFFFFF8F0);
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed, primary: seed, secondary: saffron, tertiary: maroon, brightness: Brightness.light, surface: cream),
        scaffoldBackgroundColor: cream,
        appBarTheme: const AppBarTheme(centerTitle: false, backgroundColor: Colors.transparent, elevation: 0),
        cardTheme: const CardThemeData(elevation: 0, margin: EdgeInsets.zero),
        navigationBarTheme: NavigationBarThemeData(indicatorColor: const Color(0xFFF2D6C2), backgroundColor: const Color(0xFFFFF3E8)),
        chipTheme: ChipThemeData(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
      );
  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: saffron, brightness: Brightness.dark),
        scaffoldBackgroundColor: const Color(0xFF1A1411),
        cardTheme: const CardThemeData(elevation: 0, margin: EdgeInsets.zero),
      );
}

