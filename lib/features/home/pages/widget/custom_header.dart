import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/helpers/my_responsive.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_string.dart';
import '../../../../core/utils/app_text_style.dart';
import '../../../news/pages/presentation/news_detail_screen.dart';

class CustomHeader extends StatelessWidget {
  const CustomHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ///? Title
        Text(
          AppStrings.topPredictions,
          style: GoogleFonts.aclonica(
            fontSize: 26,
            fontWeight: FontWeight.w800,
            color: AppColors.primaryColor,
            letterSpacing: -0.3,
          ),
        ),

        const SizedBox(height: 6),

        ///? Title  + News
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// subtitle
            Expanded(
              child: Text(
                AppStrings.aIPowered,
                style: GoogleFonts.aclonica(
                  fontSize: 14,
                  color: AppColors.gray,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),

            /// NEWS BUTTON
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => NewsDetailsScreen(symbol: "AAPL"),
                  ),
                );
              },
              child: Container(
                padding: MyResponsive.paddingSymmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.primaryColor, width: 1.5),
                ),
                child: Text(
                  "News",
                  style: AppTextStyles.medium18.copyWith(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
