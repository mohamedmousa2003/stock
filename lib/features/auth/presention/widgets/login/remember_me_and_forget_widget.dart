import 'package:flutter/material.dart';

import '../../../../../config/route_manager/routes.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_string.dart';
import '../../../../../core/utils/app_text_style.dart';

class RememberMeAndForgetWidget extends StatefulWidget {
  const RememberMeAndForgetWidget({super.key, required this.onChanged});

  final void Function(bool?)? onChanged;

  @override
  State<RememberMeAndForgetWidget> createState() =>
      _RememberMeAndForgetWidgetState();
}

class _RememberMeAndForgetWidgetState extends State<RememberMeAndForgetWidget> {
  bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        /// Checkbox
        Checkbox(
          value: isSelected,
          onChanged: (selected) async {
            setState(() {
              isSelected = selected!;
            });

            /// send value to parent
            widget.onChanged?.call(selected);
          },
        ),

        Text(
          AppStrings.rememberMe,
          style: AppTextStyles.regular13.copyWith(color: AppColors.baseBlack),
        ),

        const Spacer(),

        TextButton(
          onPressed: () {
            Navigator.pushNamed(context, Routes.forgetPasswordFlowRoute);
          },
          child: Text(
            "${AppStrings.forgetPassword}?",
            style: AppTextStyles.regular12.copyWith(
              decoration: TextDecoration.underline,
              color: AppColors.baseBlack,
            ),
          ),
        ),
      ],
    );
  }
}
