import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color background = Color(0xFFF7F4F4);
  static const Color headerPink = Color(0xFFD4BDBD);
  static const Color cardBg = Colors.white;
  static const Color primary = Color(0xFF6E1B52);
  static const Color mutedText = Color(0xFF8D7C7C);
  static const Color divider = Color(0xFFE9E4E4);
}

TextStyle appTitleStyle([double size = 18]) =>
    GoogleFonts.poppins(fontSize: size, fontWeight: FontWeight.w600, color: Colors.black);

TextStyle sectionHeadingStyle([double size = 16]) =>
    GoogleFonts.poppins(fontSize: size, fontWeight: FontWeight.w600, color: Colors.black);

TextStyle labelStyle([double size = 14]) =>
    GoogleFonts.poppins(fontSize: size, color: Colors.black);

TextStyle mutedStyle([double size = 13]) =>
    GoogleFonts.poppins(fontSize: size, color: AppColors.mutedText);
