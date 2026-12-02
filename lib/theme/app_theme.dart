import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF4F46E5); // indigo
  static const baru = Color(0xFF2563EB); // biru
  static const diproses = Color(0xFFF59E0B); // oranye
  static const selesai = Color(0xFF16A34A); // hijau
  static const dieskalasi = Color(0xFF6366F1); // indigo
  static const teks = Color(0xFF1E1B4B);
}

class AppTheme {
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorSchemeSeed: AppColors.primary,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      foregroundColor: AppColors.teks,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white.withValues(alpha: 0.55),
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle:
        const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
  );
}