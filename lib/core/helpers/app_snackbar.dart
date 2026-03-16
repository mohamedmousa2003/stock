import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_style.dart';

abstract class AppSnackbar {
  static void error(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text(
            message,
            style: AppTextStyles.heading2.copyWith(color: AppColors.white),
          ),
          backgroundColor: AppColors.red,
          duration: const Duration(seconds: 5),
      ),

    );
  }

  static void success(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            message,
          style: AppTextStyles.heading2.copyWith(fontWeight: FontWeight.bold, color: AppColors.white),
        ),
        backgroundColor: AppColors.greenColor,
        duration: const Duration(seconds: 3),
      ),
    );
  }
}
