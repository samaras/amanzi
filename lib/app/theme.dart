import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFF0A1628);
  static const Color accentColor = Color(0xFF00D4AA);
  static const Color warningColor = Color(0xFFFFB347);
  static const Color dangerColor = Color(0xFFFF4757);
  static const Color backgroundColor = Color(0xFF0D1F35);
  static const Color cardColor = Color(0xFF142640);
  static const Color secondaryTextColor = Color(0xB3FFFFFF);

  static ThemeData get darkTheme {
    final base = ThemeData.dark();
    final textTheme = GoogleFonts.dmSansTextTheme(base.textTheme).copyWith(
      displayLarge: GoogleFonts.exo2(color: Colors.white),
      displayMedium: GoogleFonts.exo2(color: Colors.white),
      displaySmall: GoogleFonts.exo2(color: Colors.white),
      headlineLarge: GoogleFonts.exo2(color: Colors.white),
      headlineMedium: GoogleFonts.exo2(color: Colors.white),
      headlineSmall: GoogleFonts.exo2(color: Colors.white),
      titleLarge: GoogleFonts.exo2(color: Colors.white),
      titleMedium: GoogleFonts.exo2(color: Colors.white),
      titleSmall: GoogleFonts.exo2(color: Colors.white),
      bodyLarge: GoogleFonts.dmSans(color: Colors.white),
      bodyMedium: GoogleFonts.dmSans(color: Colors.white),
      bodySmall: GoogleFonts.dmSans(color: secondaryTextColor),
      labelLarge: GoogleFonts.dmSans(color: secondaryTextColor),
      labelMedium: GoogleFonts.dmSans(color: secondaryTextColor),
      labelSmall: GoogleFonts.dmSans(color: secondaryTextColor),
    );

    return base.copyWith(
      colorScheme: base.colorScheme.copyWith(
        primary: primaryColor,
        secondary: accentColor,
        surface: cardColor,
        error: dangerColor,
        onPrimary: Colors.white,
        onSecondary: Colors.black,
      ),
      scaffoldBackgroundColor: backgroundColor,
      cardColor: cardColor,
      primaryColor: primaryColor,
      canvasColor: backgroundColor,
      iconTheme: const IconThemeData(color: Colors.white),
      textTheme: textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: accentColor.withValues(alpha: 0.5), width: 1),
        ),
        color: cardColor,
      ),
      // additional theme customizations can go here
    );
  }
}
