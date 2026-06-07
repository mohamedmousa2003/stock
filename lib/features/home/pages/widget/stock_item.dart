import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/custom_widget/stock_item_widget.dart';
import '../../../../core/custom_widget/wrapper_svg.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_image_svg.dart';
import '../../../../core/utils/app_string.dart';
import '../../../pages/view/stock/stock_details_screen.dart';
import '../model/predict_model.dart';
import 'custom_header.dart';

class StockItem extends StatelessWidget {
  const StockItem({super.key});

  @override
  Widget build(BuildContext context) {
    final redIndexes = [1, 5];
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SvgWrapper(
                    path: AppImageSvg.logo,
                    width: 150,
                    fit: BoxFit.contain,
                  ),

                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.h,
                      vertical: 6.w,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.greenColor.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: AppColors.greenColor.withOpacity(0.25),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 7.w,
                          height: 7.h,
                          decoration: const BoxDecoration(
                            color: AppColors.greenColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: 6.w),
                        Text(
                          AppStrings.marketOpen,
                          style: GoogleFonts.aclonica(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.greenColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              CustomHeader(),

              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.only(top: 8.h, bottom: 24.h),
                  itemCount: predict.length,
                  itemBuilder: (context, index) {
                    final stock = predict[index];
                    final isRed = redIndexes.contains(index);
                    return StockItemWidget(
                      stock: stock,
                      backgroundColor: isRed
                          ? AppColors.red.withOpacity(0.12)
                          : AppColors.greenColor.withOpacity(0.12),
                      borderColor: isRed
                          ? AppColors.red.withOpacity(0.25)
                          : AppColors.greenColor.withOpacity(0.25),
                      iconColor: isRed ? AppColors.red : AppColors.greenColor,
                      icon: isRed ? Icons.trending_down : Icons.trending_up,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => StockDetailsScreenPro(
                              symbol: stock.symbol,
                              model: stock,
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
