import 'package:flutter/material.dart';

class AppTheme {
  static const seed = Color(0xFF8B3A1A);
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.light),
        scaffoldBackgroundColor: const Color(0xFFFFF8F2),
        appBarTheme: const AppBarTheme(centerTitle: false),
        cardTheme: const CardThemeData(elevation: 0, margin: EdgeInsets.zero),
      );
  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.dark),
        scaffoldBackgroundColor: const Color(0xFF1A1411),
        cardTheme: const CardThemeData(elevation: 0, margin: EdgeInsets.zero),
      );
}
