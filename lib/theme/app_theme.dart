import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const greenDark = Color(0xFF0B1A0C);
  static const greenDeep = Color(0xFF163018);
  static const greenMid = Color(0xFF1F4A22);
  static const greenMain = Color(0xFF2D6E31);
  static const greenMuted = Color(0xFF4A8A4E);
  static const greenLight = Color(0xFF6DBF72);
  static const greenPale = Color(0xFFB8E8BB);
  static const greenFaint = Color(0xFFEAF6EA);
  static const sidebarDark = Color(0xFF0f1f0f);
  static const white = Color(0xFFFFFFFF);
  static const textPrimary = Color(0xFF111827);
  static const textSecondary = Color(0xFF4B5563);
  static const textTertiary = Color(0xFF9CA3AF);
  static const border = Color(0xFFE5E7EB);
  static const surface = Color(0xFFF9FAFB);
  static const bgContent = Color(0xFFF4F7F4);
  static const statGreen = Color(0xFFE8F0E8);
  static const statBlue = Color(0xFFDBEAFE);
  static const statYellow = Color(0xFFFEF9C3);
  static const statRed = Color(0xFFFEE2E2);
  static const danger = Color(0xFFEF4444);
  static const warning = Color(0xFFF59E0B);
  static const success = Color(0xFF166534);
}

class AppTextStyle {
  static const sectionTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: Color(0xFF111827),
  );
}

class AppTheme {
  static ThemeData get lightTheme {
    final base = ThemeData.light();
    return base.copyWith(
      scaffoldBackgroundColor: AppColors.bgContent,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.greenMain,
        secondary: AppColors.greenMuted,
      ),
      textTheme: GoogleFonts.plusJakartaSansTextTheme(base.textTheme).copyWith(
        displayLarge: GoogleFonts.playfairDisplay(
          fontSize: 30, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
        ),
        displayMedium: GoogleFonts.playfairDisplay(
          fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
        ),
        headlineMedium: GoogleFonts.playfairDisplay(
          fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
        ),
      ),
    );
  }
}
