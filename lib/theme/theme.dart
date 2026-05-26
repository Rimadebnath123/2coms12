import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Brand color tokens from DESIGN.md
  static const Color primaryBlue = Color(0xFF00355F);
  static const Color primaryBlueContainer = Color(0xFF0F4C81);
  static const Color primaryBlueInverse = Color(0xFFA0C9FF);
  
  static const Color secondaryTeal = Color(0xFF006B5F);
  static const Color secondaryTealContainer = Color(0xFF6DF5E1);
  static const Color onSecondaryTealContainer = Color(0xFF006F64);
  
  static const Color tertiaryOrange = Color(0xFF592300);
  static const Color tertiaryOrangeContainer = Color(0xFF7D3400);
  static const Color onTertiaryOrangeContainer = Color(0xFFFFA372);
  
  static const Color lightBackground = Color(0xFFF8F9FF);
  static const Color lightOnBackground = Color(0xFF0B1C30);
  static const Color lightSurface = Color(0xFFF8F9FF);
  static const Color lightOnSurface = Color(0xFF0B1C30);
  static const Color lightSurfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color lightSurfaceContainerLow = Color(0xFFEFF4FF);
  static const Color lightSurfaceContainer = Color(0xFFE5EEFF);
  static const Color lightSurfaceContainerHigh = Color(0xFFDCE9FF);
  static const Color lightSurfaceContainerHighest = Color(0xFFD3E4FE);
  
  static const Color darkBackground = Color(0xFF0B1C30);
  static const Color darkOnBackground = Color(0xFFEAF1FF);
  static const Color darkSurface = Color(0xFF132237);
  static const Color darkOnSurface = Color(0xFFEAF1FF);
  static const Color darkSurfaceContainerLowest = Color(0xFF0B1220);
  static const Color darkSurfaceContainerLow = Color(0xFF1B2A40);
  static const Color darkSurfaceContainer = Color(0xFF24364F);
  static const Color darkSurfaceContainerHigh = Color(0xFF2D435E);
  static const Color darkSurfaceContainerHighest = Color(0xFF375070);

  static const Color outlineLight = Color(0xFF727780);
  static const Color outlineVariantLight = Color(0xFFC2C7d1);
  static const Color outlineDark = Color(0xFF8C919C);
  static const Color outlineVariantDark = Color(0xFF42474F);

  static const Color errorRed = Color(0xFFBA1A1A);
  static const Color onErrorWhite = Color(0xFFFFFFFF);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: const ColorScheme.light(
        primary: primaryBlue,
        onPrimary: Colors.white,
        primaryContainer: primaryBlueContainer,
        onPrimaryContainer: Colors.white,
        secondary: secondaryTeal,
        onSecondary: Colors.white,
        secondaryContainer: secondaryTealContainer,
        onSecondaryContainer: onSecondaryTealContainer,
        tertiary: tertiaryOrange,
        onTertiary: Colors.white,
        tertiaryContainer: tertiaryOrangeContainer,
        onTertiaryContainer: onTertiaryOrangeContainer,
        error: errorRed,
        onError: onErrorWhite,
        surface: lightSurface,
        onSurface: lightOnSurface,
        background: lightBackground,
        onBackground: lightOnBackground,
        outline: outlineLight,
        outlineVariant: outlineVariantLight,
      ),
      scaffoldBackgroundColor: lightBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: lightSurface,
        foregroundColor: primaryBlue,
        elevation: 0,
        scrolledUnderElevation: 1.0,
      ),
      textTheme: _textTheme,
      cardTheme: CardThemeData(
        color: lightSurfaceContainerLowest,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: outlineVariantLight, width: 1),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: primaryBlueInverse,
        onPrimary: Colors.black,
        primaryContainer: primaryBlueContainer,
        onPrimaryContainer: Colors.white,
        secondary: Color(0xFF4FDBC8),
        onSecondary: Color(0xFF003730),
        secondaryContainer: Color(0xFF005048),
        onSecondaryContainer: Color(0xFF71F8E4),
        tertiary: Color(0xFFFFA372),
        onTertiary: Color(0xFF551D00),
        tertiaryContainer: Color(0xFF783200),
        onTertiaryContainer: Color(0xFFFFA372),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: darkSurface,
        onSurface: darkOnSurface,
        background: darkBackground,
        onBackground: darkOnBackground,
        outline: outlineDark,
        outlineVariant: outlineVariantDark,
      ),
      scaffoldBackgroundColor: darkBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: darkSurface,
        foregroundColor: primaryBlueInverse,
        elevation: 0,
        scrolledUnderElevation: 1.0,
      ),
      textTheme: _textTheme,
      cardTheme: CardThemeData(
        color: darkSurfaceContainerLow,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: outlineVariantDark, width: 1),
        ),
      ),
    );
  }

  static TextTheme get _textTheme {
    return TextTheme(
      headlineLarge: GoogleFonts.manrope(
        fontSize: 30,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.02,
      ),
      headlineMedium: GoogleFonts.manrope(
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: GoogleFonts.manrope(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.01,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      labelMedium: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.05,
      ),
    );
  }
}
