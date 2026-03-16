import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:stock_project/core/utils/app_colors.dart';
import '../../../../config/di/di.dart';
import '../../../../core/utils/app_string.dart';
import '../../../../core/utils/app_text_style.dart';
import '../../view_model/stock_cubit.dart';

class StockDetailsScreenPro extends StatelessWidget {
  final String symbol;
  const StockDetailsScreenPro({required this.symbol, super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<StockCubit>()..getLastFiveAdjusted(symbol),
      child: Scaffold(
        appBar: AppBar(
          title: Text(symbol),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.favorite_border, size: 35),
            ),
          ],
        ),

        body: BlocBuilder<StockCubit, StockState>(
          builder: (context, state) {
            switch (state) {
              case StockInitial() || StockLoading():
                return const Center(child: CircularProgressIndicator());

              case StockError(:final message):
                return Center(child: Text(message));

              // Success
              case StockSuccess(:final data):
                final prices =
                    data.last5Prices?.map((e) => e.toDouble()).toList() ?? [];

                if (prices.isEmpty) {
                  return const Center(child: Text(AppString.noDataAvailable));
                }

                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.black,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: const [
                              BoxShadow(
                                color: AppColors.gray,
                                blurRadius: 6,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.trending_up,
                                    color:  AppColors.greenColor,
                                    size: 32,
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    data.ticker ?? symbol,
                                    style: AppTextStyles.heading2.copyWith(
                                      color: AppColors.white,
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                "\$${prices.last}",
                                style: AppTextStyles.heading2.copyWith(
                                  color: AppColors.greenColor,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Chart
                        SizedBox(
                          height: 250,
                          child: LineChart(
                            LineChartData(
                              gridData: FlGridData(
                                show: true,
                                horizontalInterval: 10,
                              ),
                              borderData: FlBorderData(show: false),
                              titlesData: FlTitlesData(
                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    reservedSize: 30,
                                  ),
                                ),
                                leftTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    reservedSize: 40,
                                  ),
                                ),
                              ),
                              lineBarsData: [
                                LineChartBarData(
                                  spots: List.generate(
                                    prices.length,
                                    (index) =>
                                        FlSpot(index.toDouble(), prices[index]),
                                  ),
                                  isCurved: true,
                                  color: AppColors.greenColor, // Line color
                                  barWidth: 3,
                                  belowBarData: BarAreaData(
                                    show: true,
                                    gradient: LinearGradient(
                                      colors: [
                                        AppColors.greenColor,
                                        AppColors.greenColor.withOpacity(0.0),
                                      ],
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                    ),
                                  ),
                                  dotData: FlDotData(show: true),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),

                        Text(
                          AppString.lastFivePrice,
                          style: AppTextStyles.heading2.copyWith(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),

                        ...List.generate(prices.length, (index) {
                          final price = prices[index];
                          final prevPrice = index == 0
                              ? price
                              : prices[index - 1];
                          final isUp = price >= prevPrice;


                          return Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: const [
                                BoxShadow(
                                  color: AppColors.gray,
                                  blurRadius: 3,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Price $index",
                                  style: AppTextStyles.heading2.copyWith(
                                    color: AppColors.black,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Icon(
                                      isUp
                                          ? Icons.trending_up
                                          : Icons.trending_down,
                                      color: isUp ? AppColors.greenColor : AppColors.red,
                                      size: 30,
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      price.toString(),
                                      style:  AppTextStyles.heading2.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: isUp ? Colors.green : Colors.red,
                                    ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                );
            }
          },
        ),
      ),
    );
  }
}
