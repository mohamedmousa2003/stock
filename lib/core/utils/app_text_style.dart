import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';


class AppTextStyles {
  AppTextStyles._();


  static TextStyle get display => GoogleFonts.aclonica(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );


  static TextStyle get heading1 => GoogleFonts.aclonica(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );


  static TextStyle get heading2 => GoogleFonts.artifika(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );


  static TextStyle get heading3 => GoogleFonts.aclonica(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );


  static TextStyle get body => GoogleFonts.aclonica(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.black,
  );


  static TextStyle get bodySmall => GoogleFonts.aclonica(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.black,
  );


  static TextStyle get label => GoogleFonts.aclonica(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );


  static TextStyle get labelSmall => GoogleFonts.aclonica(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.black,
  );


  static TextStyle get caption => GoogleFonts.aclonica(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.black,
  );


  static TextStyle get captionBold => GoogleFonts.aclonica(
    fontSize: 11,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
    letterSpacing: 1.2,
  );

  static TextStyle get syneBold => GoogleFonts.syne(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.gray,
    letterSpacing: 1.4,
  );


  static const TextStyle regular12 = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle regular13 = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle regular14 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle regular16 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle regular20 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle regular24 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w400,
  );

  // =========================
  // Medium (FontWeight.w500)
  // =========================

  static const TextStyle medium16 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle medium18 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle medium20 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
  );

  // =========================
  // SemiBold (FontWeight.w600)
  // =========================

  static const TextStyle semiBold12 = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
  );

}