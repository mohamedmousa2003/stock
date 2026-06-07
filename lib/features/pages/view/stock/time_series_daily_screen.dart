import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stock_project/core/utils/app_colors.dart';
import 'package:stock_project/core/utils/app_text_style.dart';

import '../../view_model/time_series_daily/time_series_daily_cubit.dart';

class TimeSeriesDailyScreen extends StatelessWidget {
  const TimeSeriesDailyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TimeSeriesDailyCubit, TimeSeriesDailyState>(
      builder: (context, state) {
        if (state is TimeSeriesDailyLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is TimeSeriesDailyError) {
          return Center(child: Text(state.message));
        }

        if (state is TimeSeriesDailyLoaded) {
          final data = state.data;

          final open = double.tryParse(data.open ?? "0") ?? 0;
          final close = double.tryParse(data.close ?? "0") ?? 0;

          final high = double.tryParse(data.high ?? "0") ?? 0;
          final low = double.tryParse(data.low ?? "0") ?? 0;

          final isUp = close >= open;
          final color = isUp ? Colors.green : Colors.red;

          final change = (close - open);
          final changePercent = open == 0 ? 0 : (change / open) * 100;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16.w),
                  margin: EdgeInsets.only(bottom: 10.h),
                  decoration: _cardDecoration(),
                  child: Row(
                    children: [
                      Icon(
                        Icons.update,
                        color: AppColors.primaryColor,
                        size: 30,
                      ),
                      SizedBox(width: 10.w),

                      Text(
                        "Last Updated: ${data.lastRefreshed ?? "-"}",
                        style: AppTextStyles.regular20.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),

                /// ================= HEADER CARD =================
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: _cardDecoration(),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Market Overview",
                            style: AppTextStyles.regular16.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            "\$${close.toStringAsFixed(2)}",
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: color,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            "${change.toStringAsFixed(2)} (${changePercent.toStringAsFixed(2)}%)",
                            style: TextStyle(
                              color: color,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              isUp ? Icons.trending_up : Icons.trending_down,
                              color: color,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              isUp ? "BULLISH" : "BEARISH",
                              style: TextStyle(
                                color: color,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                /// ================= KPI ROW =================
                Row(
                  children: [
                    _kpiCard(
                      "Open",
                      open.toStringAsFixed(2),
                      Icons.open_in_new,
                    ),
                    _kpiCard(
                      "High",
                      high.toStringAsFixed(2),
                      Icons.arrow_upward,
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    _kpiCard(
                      "Low",
                      low.toStringAsFixed(2),
                      Icons.arrow_downward,
                    ),
                    _kpiCard("Close", close.toStringAsFixed(2), Icons.flag),
                  ],
                ),

                const SizedBox(height: 12),

                /// ================= VOLUME CARD =================
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: _cardDecoration(),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Volume",
                        style: AppTextStyles.regular20.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        data.volume ?? "-",
                        style: AppTextStyles.regular20.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),
              ],
            ),
          );
        }

        return const SizedBox();
      },
    );
  }

  /// ================= CARD STYLE =================
  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.08),
          blurRadius: 20,
          offset: const Offset(0, 10),
        ),
      ],
    );
  }

  /// ================= KPI CARD =================
  Widget _kpiCard(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 6.h),
        padding: EdgeInsets.all(16.r),
        decoration: _cardDecoration(),
        child: Column(
          children: [
            Icon(icon, color: AppColors.black, size: 25),
            SizedBox(height: 8.h),
            Text(
              title,
              style: AppTextStyles.regular20.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 6.h),

            Text(value, style: AppTextStyles.medium18),
          ],
        ),
      ),
    );
  }
}
