import 'package:flutter/material.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_string.dart';
import '../../../../../core/utils/app_text_style.dart';

class RememberMeAndForgetWidget extends StatefulWidget {
  const RememberMeAndForgetWidget({
    super.key,
    required this.onChanged,
  });

  final void Function(bool?)? onChanged;

  @override
  State<RememberMeAndForgetWidget> createState() =>
      _RememberMeAndForgetWidgetState();
}

class _RememberMeAndForgetWidgetState
    extends State<RememberMeAndForgetWidget> {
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
          AppString.rememberMe,
          style: AppTextStyles.caption.copyWith(
            color: AppColors.primaryColor,
          ),
        ),

        const Spacer(),

        TextButton(
          onPressed: () {},
          child: Text(
            "${AppString.forgetPassword}?",
            style: AppTextStyles.caption.copyWith(
              decoration: TextDecoration.underline,
              color: AppColors.primaryColor,

            ),
          ),
        )
      ],
    );
  }
}