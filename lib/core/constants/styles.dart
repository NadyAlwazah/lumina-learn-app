import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_constants.dart';

abstract final class Styles {
  static double get s10 => 10;
  static double get s11 => 11;
  static double get s12 => 12;
  static double get s13 => 13;
  static double get s14 => 14;
  static double get s15 => 15;
  static double get s16 => 16;
  static double get s18 => 18;
  static double get s20 => 20;
  static double get s24 => 24;
  static double get s28 => 28;
  static double get s30 => 30;
  static double get s32 => 32;
  static double get s34 => 34;
  static double get s40 => 40;

  //! Playfair - Main Titles
  static TextStyle textStylePlayfair({
    double fontSize = 28,
    FontWeight fontWeight = FontWeight.w700,
    Color color = AppColors.textPrimary,
    double? height,
    double? letterSpacing,
    FontStyle fontStyle = FontStyle.normal,
    double? width,
    double? opticalSize,
  }) {
    return TextStyle(
      fontFamily: AppConstants.playfair,
      fontSize: fontSize.sp,
      fontWeight: fontWeight,
      fontStyle: fontStyle,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
      fontVariations: [
        if (width != null) FontVariation('wdth', width),
        if (opticalSize != null) FontVariation('opsz', opticalSize),
      ],
    );
  }

  //! Playfair - Numbers : المائلة
  static TextStyle textStylePlayfairNumbers({
    double fontSize = 20,
    FontWeight fontWeight = FontWeight.w600,
    Color? color,
    double height = 1.3,
    double letterSpacing = -0.15,
  }) {
    return TextStyle(
      fontFamily: AppConstants.playfair,
      fontSize: fontSize.sp,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
      fontVariations: [FontVariation('opsz', fontSize.sp)],
    );
  }

  // numbers - spline sans mono -  العادية
  static TextStyle textStyleSplineSansMonoNumbers({
    double fontSize = 11,
    FontWeight fontWeight = FontWeight.w500,
    Color? color,
    double height = 1.3,
    double letterSpacing = 0.2,
  }) {
    return TextStyle(
      fontFamily: AppConstants.splineSansMono,
      fontSize: fontSize.sp,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
      fontVariations: [FontVariation('opsz', fontSize.sp)],
    );
  }

  //! Alata - Body Text

  static TextStyle textStyleAlata({
    double fontSize = 14,
    Color color = AppColors.textSecondary,
    double height = 1.5,
    double letterSpacing = 0.1,
    FontWeight? fontWeight = FontWeight.w400,
  }) {
    return TextStyle(
      fontFamily: AppConstants.splineSansMono,
      fontSize: fontSize.sp,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle textStyleSplineSansMono({
    double fontSize = 11,
    Color color = AppColors.white,
    double letterSpacing = 1,
  }) {
    return TextStyle(
      fontFamily: AppConstants.splineSansMono,
      fontSize: fontSize.sp,
      color: color,
      letterSpacing: letterSpacing,
    );
  }
}
