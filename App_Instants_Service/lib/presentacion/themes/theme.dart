import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

mixin reserveColors {
  static final yellow = Color(0xFFEA830A);
  static final blackSlidebar = Color(0xFF111417);
  static final darkTextBlue = Color(0xFF114B5F);
  static final fontGray = Color(0xFFF5F5FA);
  static final grayleter = Color(0xFF828282);
  static final buttonBlue = Color(0xFF88F8FF);
  static final calendarBlue = Color(0xFFC1C2FF);
  static final homeScreen = Color(0xFFE5F6FF);
  static final buttonBlueOscure = Color(0xFF3B5998);
  static final withe = Color(0xFFFFFFFF);
  static final buttonBlueClare = Color(0xFF88F8FF);
  static final search = Color(0xFFE2EBF0);
  static final oscureleter = Color(0xFF111417);
  static final green = Color(0xFF219653);
  static final cardblue = Color(0xFFECF0F3);
  static final orange = Color(0xFFFEC53E);
  static final red = Color(0xFFFE3E3E);
  static final redTwo = Color(0xFFE62B2B);
  static final grayclare = Color(0xFFDADADA);
  static final grayborder = Color(0xFFF2F2F2);
  static final leterPurple = Color(0xFF6A515E);
  static final grayicon = Color(0xFFA5A6F6);
  static final buttonBlueMedium = Color(0xFF56CCF2);
  static final borderCalendar = Color(0xFFE5E5E5);
  static final leterCalendar = Color(0xFFA5A6F6);
  static final historias = Color(0xFFDAF0FF);
  static final historias2 = Color(0xFFDAF0FF);
}

final reserveTheme = ThemeData(
  textTheme: GoogleFonts.poppinsTextTheme().apply(
      bodyColor: reserveColors.blackSlidebar,
      displayColor: reserveColors.blackSlidebar),
);
