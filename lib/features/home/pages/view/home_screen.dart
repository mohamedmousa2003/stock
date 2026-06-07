import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stock_project/core/utils/app_image_svg.dart';
import 'package:stock_project/core/utils/app_text_style.dart';

import '../../../../config/route_manager/routes.dart';
import '../../../../core/custom_widget/stock_item_widget.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../chat/presentation/views/smart_coach_view.dart';
import '../../../pages/view/stock/stock_details_screen.dart';
import '../model/predict_model.dart';
import '../widget/custom_header.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final redIndexes = [1];
    return Scaffold(
      backgroundColor: AppColors.white,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => SmartCoachChatView()),
          );
        },
        backgroundColor: AppColors.transparent,
        child: Image.asset(AppImageSvg.chat),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),

        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomHeader(),

              SizedBox(height: 8.h),

              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15.r),
                ),
                child: Image.asset(
                  AppImageSvg.paymentCard,
                  width: double.infinity,
                  height: 150.h,
                  fit: BoxFit.cover,
                ),
              ),

              SizedBox(height: 10.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Portfolio",
                    style: AppTextStyles.heading3.copyWith(
                      color: AppColors.black,
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, Routes.stockItem);
                    },
                    child: Text(
                      "View All",
                      style: AppTextStyles.regular16.copyWith(
                        color: AppColors.greenColor,
                      ),
                    ),
                  ),
                ],
              ),

              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.only(top: 8, bottom: 24),
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    final stock = predict[index];
                    final isRed = redIndexes.contains(index);
                    return StockItemWidget(
                      stock: stock,
                      backgroundColor: isRed
                          ? AppColors.red.withOpacity(0.12)
                          : AppColors.greenColor.withOpacity(0.12),
                      borderColor: AppColors.greenColor.withOpacity(0.25),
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
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}
