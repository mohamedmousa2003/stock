import 'package:flutter/material.dart';

import '../../../../core/custom_widget/custom_button.dart';
import '../../../../core/helpers/my_responsive.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_string.dart';
import '../../../../core/utils/app_text_style.dart';

class LogoutDialog extends StatelessWidget {
  const LogoutDialog({super.key, required this.onLogout});

  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(MyResponsive.radius(value: 10)),
      ),
      child: Padding(
        padding: MyResponsive.paddingSymmetric(horizontal: 30, vertical: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(AppStrings.warning, style: AppTextStyles.regular24),
            SizedBox(height: MyResponsive.height(value: 36)),
            Text(
              AppStrings.logoutWarning,
              textAlign: TextAlign.center,
              style: AppTextStyles.medium16.copyWith(
                color: AppColors.baseBlack.withValues(alpha: 0.5),
              ),
            ),
            SizedBox(height: MyResponsive.height(value: 36)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: CustomButton(
                    title: AppStrings.cancel,
                    backgroundColor: AppColors.baseWhite,
                    foregroundColor: AppColors.primaryColor,
                    onPressed: () => Navigator.pop(context),
                    radiusValue: 10,
                  ),
                ),
                SizedBox(width: MyResponsive.width(value: 16)),
                Expanded(
                  child: CustomButton(
                    title: AppStrings.logOut,
                    onPressed: onLogout,
                    radiusValue: 10,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
