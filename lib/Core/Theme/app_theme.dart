import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppPalette {
  const AppPalette._();

  static const Color background = Color(0xFF070B14);
  static const Color surface = Color(0xFF0E1728);
  static const Color elevatedSurface = Color(0xFF111C30);
  static const Color border = Color(0xFF1F2D40);
  static const Color accent = Color(0xFF7CF5C4);
  static const Color accentSecondary = Color(0xFF5BC0EB);
  static const Color textPrimary = Color(0xFFF5F7FF);
  static const Color textMuted = Color(0xFF9BA6BF);
  static const Color warning = Color(0xFFFFB86C);
}

class AppTheme {
  const AppTheme._();

  static ThemeData get dark {
    final baseTextTheme = GoogleFonts.manropeTextTheme(
      ThemeData(brightness: Brightness.dark).textTheme,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppPalette.background,
      colorScheme: ColorScheme.fromSeed(
        brightness: Brightness.dark,
        seedColor: AppPalette.accent,
        surface: AppPalette.surface,
      ),
      textTheme: baseTextTheme.apply(
        bodyColor: AppPalette.textPrimary,
        displayColor: AppPalette.textPrimary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        foregroundColor: AppPalette.textPrimary,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppPalette.elevatedSurface,
        hintStyle: baseTextTheme.bodyMedium?.copyWith(
          color: AppPalette.textMuted,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppPalette.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppPalette.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppPalette.accent),
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 18,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style:
            ElevatedButton.styleFrom(
              backgroundColor: AppPalette.accent,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              textStyle: baseTextTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                letterSpacing: 0.1,
              ),
            ).copyWith(
              overlayColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.disabled)) {
                  return Colors.transparent;
                }
                return AppPalette.accentSecondary.withValues(alpha: 0.18);
              }),
            ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          backgroundColor: AppPalette.elevatedSurface,
          foregroundColor: AppPalette.textPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: AppPalette.border),
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: AppPalette.elevatedSurface.withValues(alpha: 0.82),
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppPalette.border),
        ),
        elevation: 0,
      ),
      dividerTheme: const DividerThemeData(
        color: AppPalette.border,
        thickness: 1,
        space: 24,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppPalette.elevatedSurface,
        labelStyle: baseTextTheme.labelLarge?.copyWith(
          color: AppPalette.textPrimary,
          fontWeight: FontWeight.w600,
        ),
        selectedColor: AppPalette.accent.withValues(alpha: 0.15),
        side: const BorderSide(color: AppPalette.border),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppPalette.accent,
      ),
    );
  }

  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [Color(0xFF0C1529), Color(0xFF0A0F1F), Color(0xFF0A101A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient glassGradient = LinearGradient(
    colors: [Color(0x1AFFFFFF), Color(0x0DFFFFFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
