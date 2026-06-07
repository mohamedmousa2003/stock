import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stock_project/features/pages/widget/section_text_label.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_string.dart';

class CompanyField extends StatelessWidget {
  CompanyField({super.key,required this.companyController});
  TextEditingController companyController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTextLabel(label: AppStrings.companySymbol),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.gray,width: 2),
          ),
          child: TextField(
            controller: companyController,
            style: GoogleFonts.jetBrainsMono(
                color: AppColors.black,
                fontSize: 18, fontWeight: FontWeight.bold),
            decoration: InputDecoration(
              hintText: AppStrings.enterCompany,
              hintStyle: GoogleFonts.syne(color: AppColors.gray, fontSize: 13),
              prefixIcon: const Icon(Icons.business_rounded,
                  color: AppColors.black, size: 30),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 16),
            ),
          ),
        ),
      ],
    );
  }
}
