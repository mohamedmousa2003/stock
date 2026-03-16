import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../helpers/my_responsive.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_style.dart';

class AppTheme {
  static final appTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.white,

    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.white,
      elevation: 0,
      centerTitle: true,
      scrolledUnderElevation: 0,
      titleTextStyle:GoogleFonts.aclonica(
        fontSize: 22,
        fontWeight: FontWeight.w800,
        color: AppColors.primaryColor,
        letterSpacing: -0.5,
      ),
      iconTheme: IconThemeData(color: AppColors.black),
    ),

    inputDecorationTheme: InputDecorationTheme(
      labelStyle: AppTextStyles.regular12.copyWith(color: AppColors.baseGray),
      floatingLabelStyle: AppTextStyles.regular12.copyWith(
        color: AppColors.baseGray,
      ),
      filled: true,
      fillColor: AppColors.baseWhite,
      errorStyle: AppTextStyles.regular12,
      hintStyle: AppTextStyles.regular14.copyWith(
        color: AppColors.hintTextGray,
      ),
      contentPadding: EdgeInsets.symmetric(
        horizontal: MyResponsive.width(value: 8),
        vertical: MyResponsive.height(value: 12),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(MyResponsive.radius(value: 4)),
        borderSide: BorderSide(color: AppColors.baseGray),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(MyResponsive.radius(value: 4)),
        borderSide: BorderSide(color: AppColors.baseGray),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(MyResponsive.radius(value: 4)),
        borderSide: BorderSide(color: AppColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(MyResponsive.radius(value: 4)),
        borderSide: BorderSide(color: AppColors.error),
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        minimumSize: Size(double.infinity, MyResponsive.height(value: 48)),
        textStyle: AppTextStyles.medium16,
        foregroundColor: AppColors.baseWhite,
        backgroundColor: AppColors.primaryColor,
        disabledBackgroundColor: AppColors.disabledGray,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MyResponsive.radius(value: 100)),
        ),
      ),
    ),



  );
}
