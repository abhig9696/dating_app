import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyle {
  static TextStyle heading = GoogleFonts.inter(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  );

  static TextStyle title = GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );

  static TextStyle body = GoogleFonts.inter(
    fontSize: 15,
    color: Colors.grey.shade700,
  );

  static TextStyle chip = GoogleFonts.inter(
    fontSize: 12,
    color: Colors.white,
    fontWeight: FontWeight.w600,
  );
}