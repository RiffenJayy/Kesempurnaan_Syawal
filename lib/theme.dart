import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Emerald Palette
  static const Color emerald50 = Color(0xFFECFDF5);
  static const Color emerald100 = Color(0xFFD1FAE5);
  static const Color emerald200 = Color(0xFFA7F3D0);
  static const Color emerald300 = Color(0xFF6EE7B7);
  static const Color emerald400 = Color(0xFF34D399);
  static const Color emerald500 = Color(0xFF10B981);
  static const Color emerald600 = Color(0xFF059669);
  static const Color emerald700 = Color(0xFF047857);
  static const Color emerald800 = Color(0xFF065F46);
  static const Color emerald900 = Color(0xFF064E3B);
  static const Color emerald950 = Color(0xFF022C22);

  // Fonts
  static final TextStyle fontGeneral = GoogleFonts.inter();
  static final TextStyle fontArabic = GoogleFonts.amiri();
  // New Title Font for Loading Screen & Header
  static final TextStyle fontTitle = GoogleFonts.playfairDisplay();

  // Card Gradients
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF1A4731),
      Color(0xFF2F5E48),
      Color(0xFF143625),
    ],
  );

  // Glassmorphism Style (Light)
  static BoxDecoration glassDecoration = BoxDecoration(
    color: Colors.white.withOpacity(0.9),
    borderRadius: BorderRadius.circular(32),
    border: Border.all(color: Colors.white.withOpacity(0.6)),
    boxShadow: [
      BoxShadow(
        color: emerald900.withOpacity(0.1),
        blurRadius: 20,
        offset: const Offset(0, 10),
      ),
    ],
  );

  // Glassmorphism Style (Dark)
  static BoxDecoration glassDecorationDark = BoxDecoration(
    color: emerald950.withOpacity(0.8),
    borderRadius: BorderRadius.circular(32),
    border: Border.all(color: emerald800.withOpacity(0.5)),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.3),
        blurRadius: 20,
        offset: const Offset(0, 10),
      ),
    ],
  );
}