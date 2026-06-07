import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stock_project/core/utils/app_text_style.dart';

import '../../features/home/pages/model/predict_model.dart';
import '../utils/app_colors.dart';

class StockItemWidget extends StatelessWidget {
  final PredictModel stock;
  final IconData icon;
  final VoidCallback onTap;
  final VoidCallback? onTapIcon;
  final Color backgroundColor;
  final Color iconColor;
  final Color borderColor;

  const StockItemWidget({
    super.key,
    required this.stock,
    required this.onTap,
    this.icon = Icons.trending_up,
    required this.backgroundColor,
    required this.iconColor,
    required this.borderColor,
    this.onTapIcon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        margin: EdgeInsets.only(bottom: 10.h),
        elevation: 8,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.white.withOpacity(0.07),
              width: 5,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: AppColors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(stock.image, fit: BoxFit.contain),
                ),
              ),
              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      stock.symbol,
                      style: AppTextStyles.label.copyWith(letterSpacing: 0.4),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      stock.subString,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.labelSmall.copyWith(
                        color: AppColors.gray,
                      ),
                    ),
                  ],
                ),
              ),

              GestureDetector(
                onTap: onTapIcon,
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: borderColor, width: 1),
                  ),
                  child: Icon(icon, size: 30, color: iconColor),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
