import 'package:flutter/material.dart';
import 'package:distill/constants/app_colors.dart';

/// Font family constants used throughout the app.
abstract class AppFonts {
  static const heading = 'BBBPoppins';
  static const body = 'SFProRounded';
}

extension AppTextStyle on BuildContext {
  TextStyle _heading(
    double size,
    FontWeight weight, {
    Color color = AppColors.textPrimary,
    FontStyle fontStyle = FontStyle.normal,
    double? height,
  }) {
    return TextStyle(
      fontFamily: AppFonts.heading,
      fontSize: size,
      fontWeight: weight,
      fontStyle: fontStyle,
      color: color,
      height: height,
    );
  }

  TextStyle _body(
    double size,
    FontWeight weight, {
    Color color = AppColors.textPrimary,
    FontStyle fontStyle = FontStyle.normal,
    double? height,
  }) {
    return TextStyle(
      fontFamily: AppFonts.body,
      fontSize: size,
      fontWeight: weight,
      fontStyle: fontStyle,
      color: color,
      height: height,
    );
  }

  // ─── Headlines (BBBPoppins) ───

  TextStyle get h1 => _heading(40, FontWeight.w700, height: 1);
  TextStyle get h2 => _heading(28, FontWeight.w700);
  TextStyle get h3 => _heading(24, FontWeight.w600);

  // ─── Titles (BBBPoppins) ───

  TextStyle get t1 => _heading(20, FontWeight.w600);
  TextStyle get t2 => _heading(18, FontWeight.w600);
  TextStyle get t3 => _heading(16, FontWeight.w600);

  // ─── Body (SFProRounded) ───

  TextStyle get b1 => _body(16, FontWeight.w600);
  TextStyle get b2 => _body(14, FontWeight.w400);
  TextStyle get b3 => _body(12, FontWeight.w600);

  // ─── Labels (SFProRounded) ───

  TextStyle get l1 => _body(14, FontWeight.w600);
  TextStyle get l2 => _body(12, FontWeight.w500);
  TextStyle get l3 => _body(10, FontWeight.w400);

  // ─── Weight variants & italics ───

  TextStyle get thickText => _body(18, FontWeight.w800);
  TextStyle get lightText => _body(18, FontWeight.w300);
  TextStyle get extraLightText => _body(18, FontWeight.w200);
  TextStyle get italicBody => _body(
    14,
    FontWeight.w400,
    fontStyle: FontStyle.italic,
  );
}

extension TextStyleSecondary on TextStyle {
  TextStyle get secondary => copyWith(color: AppColors.white);

  TextStyle get tertiary => copyWith(color: AppColors.textTertiary);
}

/// Alias on TextStyle so you can write `.withStyle(...)` if you prefer
extension TextStyleWithStyle on TextStyle {
  TextStyle withStyle({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    FontStyle? fontStyle,
    String? fontFamily,
  }) {
    return copyWith(
      fontFamily: fontFamily,
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontStyle: fontStyle,
      color: color,
    );
  }
}
