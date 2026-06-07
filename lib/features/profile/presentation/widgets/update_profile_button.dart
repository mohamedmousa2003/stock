import 'package:flutter/material.dart';

import '../../../../core/custom_widget/custom_button.dart';
import '../../../../core/utils/app_string.dart';

class UpdateProfileButton extends StatelessWidget {
  const UpdateProfileButton({
    super.key,
    required this.canSubmit,
    required this.isLoading,
    required this.onPressed,
  });

  final bool canSubmit;
  final bool isLoading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      onPressed: canSubmit && !isLoading ? onPressed : null,
      isLoading: isLoading,
      title: AppStrings.update,
    );
  }
}
