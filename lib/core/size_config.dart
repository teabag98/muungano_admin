import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SizeConfig {
  static const double padding2 = 2.0;
  static const double padding4 = 4.0;
  static const double padding8 = 8.0;
  static const double padding12 = 12.0;
  static const double padding16 = 16.0;
  static const double padding20 = 20.0;
  static const double padding24 = 24.0;
  static const double padding30 = 30.0;

  final BuildContext context;
  const SizeConfig({required this.context});
  double get screenWidth => MediaQuery.of(context).size.width;
  double get screenHeight => MediaQuery.of(context).size.height;
  bool get isWiderWidth => MediaQuery.of(context).size.height > 700;
  bool get maxPhoneHeight => MediaQuery.of(context).size.height > 600;
  double get onboardButtonWidth => screenWidth < 430 ? 370 : 190;
  double get size35HeightScaled => screenHeight * 0.0385;
  double get size45HeightScaled => screenHeight * 0.0516;
  double get size20HeightScaled => screenHeight * 0.0245;
  double get size15HeightScaled => screenHeight * 0.0176;
  double get size18HeightScaled => screenHeight * 0.022;
  double get size70HeightScaled => screenHeight * 0.084;
  double get size50HeightScaled => screenHeight * 0.061;
  double get size25HeightScaled => screenHeight * 0.031;

  TextStyle get h5Theme => GoogleFonts.roboto().copyWith(
      fontSize: heightScaledSize(
          Theme.of(context).textTheme.headlineSmall?.fontSize));

  TextStyle get h4Theme => GoogleFonts.roboto().copyWith(
      fontSize: heightScaledSize(
          Theme.of(context).textTheme.headlineMedium?.fontSize));

  TextStyle get h3Theme => GoogleFonts.roboto().copyWith(
      fontSize:
          heightScaledSize(Theme.of(context).textTheme.displaySmall?.fontSize));

  TextStyle get h2Theme => GoogleFonts.roboto(
      fontSize: heightScaledSize(
          Theme.of(context).textTheme.displayMedium?.fontSize));

  TextStyle get h1Theme => GoogleFonts.roboto(
      fontSize:
          heightScaledSize(Theme.of(context).textTheme.displayLarge?.fontSize));

  TextStyle get body2Theme => GoogleFonts.roboto(
      fontSize:
          heightScaledSize(Theme.of(context).textTheme.bodyMedium?.fontSize));

  TextStyle get body1Theme => GoogleFonts.roboto(
      fontWeight: FontWeight.w500,
      fontSize:
          heightScaledSize(Theme.of(context).textTheme.bodyLarge?.fontSize));

  TextStyle get subtitle1Theme => GoogleFonts.roboto(
      fontSize:
          heightScaledSize(Theme.of(context).textTheme.titleMedium?.fontSize));

  TextStyle get buttonTextTheme => GoogleFonts.roboto(
      fontSize:
          heightScaledSize(Theme.of(context).textTheme.labelLarge?.fontSize));

  double heightScaledSize(double? size) {
    if (size == null) return 0.0;
    if (screenHeight >= 700 && screenWidth >= 400) {
      return size;
    }
    if (screenHeight >= 500 && screenWidth > 350) {
      return size * 0.8;
    }

    return size * 0.6;
  }

  widthScaledSize(int i) {}
}