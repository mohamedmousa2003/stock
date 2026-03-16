import 'package:flutter/material.dart';
import 'package:stock_project/core/utils/app_text_style.dart';
import '../../../core/utils/app_colors.dart';
import '../view/model/predict_model.dart';

class StockItemWidget extends StatelessWidget {
  final PredictModel stock;
  final VoidCallback onTap;

  const StockItemWidget({super.key, required this.stock, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        elevation: 8,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.white.withOpacity(0.07), width: 5),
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
                      style:  AppTextStyles.label.copyWith(
                        letterSpacing: 0.4,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      stock.subString,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.labelSmall.copyWith(
                        color: AppColors.gray,
                      )
                    ),
                  ],
                ),
              ),

              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.greenColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.greenColor.withOpacity(0.25),
                    width: 1,
                  ),
                ),
                child: const Icon(
                  Icons.trending_up,
                  size: 30,
                  color: AppColors.greenColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
