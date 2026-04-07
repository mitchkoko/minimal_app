import 'package:flutter/material.dart';

/// Grey-based light and dark themes for a minimal, clean aesthetic.
///
/// Use these as-is or as a starting point for your own theme.
/// All minimal_app widgets use `Theme.of(context)` internally,
/// so they work with any theme — these are just convenient defaults.
class MinimalTheme {
  MinimalTheme._();

  /// Light theme — clean greys, no color noise.
  static ThemeData light() {
    return ThemeData(
      colorScheme: ColorScheme.light(
        primary: Colors.grey.shade600,
        secondary: Colors.grey.shade100,
        tertiary: Colors.white,
        inversePrimary: Colors.grey.shade900,
        surface: Colors.grey.shade200,
      ),
      scaffoldBackgroundColor: Colors.grey.shade200,
    );
  }

  /// Dark theme — true dark, no blue tint.
  static ThemeData dark() {
    return ThemeData(
      colorScheme: const ColorScheme.dark(
        primary: Color.fromARGB(255, 105, 105, 105),
        secondary: Color.fromARGB(255, 15, 15, 15),
        tertiary: Color.fromARGB(255, 35, 35, 35),
        inversePrimary: Color(0xFFBDBDBD),
      ),
      scaffoldBackgroundColor: const Color.fromARGB(255, 25, 25, 25),
    );
  }
}
