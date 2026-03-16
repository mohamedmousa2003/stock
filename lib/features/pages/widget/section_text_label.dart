import 'package:flutter/material.dart';
import 'package:stock_project/core/utils/app_text_style.dart';

class SectionTextLabel extends StatelessWidget {
  const SectionTextLabel({super.key,required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: AppTextStyles.syneBold,
    );
  }
}
