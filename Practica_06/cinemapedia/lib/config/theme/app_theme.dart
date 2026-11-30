import 'package:flutter/material.dart';

/// Tema visual de Cinemapedia: paleta rosa y morado.
class AppTheme {
  static const Color purple = Color(0xFF7B2CBF);
  static const Color deepPurple = Color(0xFF3B0F78);
  static const Color lilac = Color(0xFFF3D9FF);
  static const Color pink = Color(0xFFE91E8C);
  static const Color softPink = Color(0xFFFFF0F8);
  static const Color mutedPurple = Color(0xFFB08DCB);

  /// Degradado rosa → morado usado en cabeceras y detalles.
  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF6FBE), Color(0xFF5B21B6)],
  );

  ThemeData getTheme() {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.light,
        ).copyWith(
          primary: purple,
          onPrimary: Colors.white,
          primaryContainer: lilac,
          onPrimaryContainer: deepPurple,
          secondary: pink,
          onSecondary: Colors.white,
          secondaryContainer: const Color(0xFFFFD6EC),
          onSecondaryContainer: const Color(0xFF5B0A3A),
          surface: softPink,
          onSurface: const Color(0xFF2A1040),
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: softPink,
      appBarTheme: const AppBarTheme(
        backgroundColor: softPink,
        foregroundColor: deepPurple,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: pink,
        unselectedItemColor: mutedPurple,
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: Colors.white,
        selectedColor: const Color(0xFFFFD6EC),
        checkmarkColor: deepPurple,
        labelStyle: const TextStyle(color: deepPurple),
        side: const BorderSide(color: lilac),
        shape: const StadiumBorder(),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: purple,
          foregroundColor: Colors.white,
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: pink,
        foregroundColor: Colors.white,
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: deepPurple,
        contentTextStyle: TextStyle(color: Colors.white),
        behavior: SnackBarBehavior.floating,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(color: pink),
      dividerTheme: const DividerThemeData(color: lilac),
    );
  }
}
