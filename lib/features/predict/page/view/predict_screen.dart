import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stock_project/core/utils/app_colors.dart';

import '../../../../config/di/di.dart';
import '../../../../core/utils/app_string.dart';
import '../../../pages/view_model/stock_cubit.dart';
import '../../../pages/widget/company_field.dart';
import '../../../pages/widget/section_text_label.dart';

class StockPredictionScreen extends StatefulWidget {
  const StockPredictionScreen({super.key});

  @override
  State<StockPredictionScreen> createState() => _StockPredictionScreenState();
}

class _StockPredictionScreenState extends State<StockPredictionScreen> {
  final TextEditingController companyController = TextEditingController();
  final List<TextEditingController> priceControllers = List.generate(
    5,
    (index) => TextEditingController(),
  );

  List<double> get prices =>
      priceControllers.map((e) => double.tryParse(e.text) ?? 0).toList();

  void predict() {
    context.read<PredictCubit>().predictStock(companyController.text, prices);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PredictCubit>(),
      child: Scaffold(
        appBar: AppBar(title: Text(AppStrings.stockPrediction)),

        body: BlocConsumer<PredictCubit, PredictState>(
          listener: (context, state) {
            if (state is PredictStateError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: AppColors.red,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CompanyField(companyController: companyController),
                  SizedBox(height: 24.h),
                  SectionTextLabel(label: AppStrings.historicalPrices),
                  SizedBox(height: 12.h),
                  _pricesInputs(),
                  SizedBox(height: 24.h),
                  SectionTextLabel(label: AppStrings.priceChart),
                  SizedBox(height: 12.h),
                  _chart(),
                  SizedBox(height: 28),
                  _predictButton(state),
                  SizedBox(height: 24.h),
                  if (state is PredictStateSuccess) _resultCard(state),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _pricesInputs() {
    return Column(
      children: List.generate(5, (index) {
        return Padding(
          padding: EdgeInsets.only(bottom: 10.h),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(color: AppColors.gray, width: 1.5),
            ),
            child: TextField(
              controller: priceControllers[index],
              keyboardType: TextInputType.number,
              style: GoogleFonts.jetBrainsMono(
                color: AppColors.black,
                fontSize: 15,
              ),
              decoration: InputDecoration(
                hintText: 'Price ${index + 1}',
                hintStyle: GoogleFonts.syne(
                  color: AppColors.black,
                  fontSize: 15,
                ),
                prefixIcon: Container(
                  margin: EdgeInsets.all(10.h),
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: AppColors.greenColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Center(
                    child: Text(
                      '${index + 1}',
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.greenColor,
                      ),
                    ),
                  ),
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  // ── Chart ─────────────────────────────────────────────────────────────────
  Widget _chart() {
    return Container(
      height: 200.h,
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            getDrawingHorizontalLine: (_) =>
                FlLine(color: Colors.white.withOpacity(0.05), strokeWidth: 1),
            getDrawingVerticalLine: (_) =>
                FlLine(color: Colors.white.withOpacity(0.05), strokeWidth: 1),
          ),
          titlesData: const FlTitlesData(show: false), // ✅ original
          borderData: FlBorderData(show: false), // ✅ original
          lineBarsData: [
            LineChartBarData(
              spots: List.generate(
                prices.length,
                (index) => FlSpot(
                  index.toDouble(),
                  prices[index], // ✅ original
                ),
              ),
              isCurved: true,
              // ✅ original
              color: AppColors.greenColor,
              // ✅ original green
              barWidth: 3,
              // ✅ original ~4
              dotData: FlDotData(
                show: true, // ✅ original
                getDotPainter: (spot, _, __, ___) => FlDotCirclePainter(
                  radius: 4,
                  color: AppColors.greenColor,
                  strokeWidth: 2,
                  strokeColor: AppColors.bg,
                ),
              ),
              belowBarData: BarAreaData(
                show: true,
                color: AppColors.greenColor.withOpacity(0.08),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Predict Button ────────────────────────────────────────────────────────
  Widget _predictButton(PredictState state) {
    if (state is PredictStateLoading) {
      // ✅ original loading check
      return Center(
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppColors.surface,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.border),
          ),
          child: const Padding(
            padding: EdgeInsets.all(12),
            child: CircularProgressIndicator(
              color: AppColors.accent,
              strokeWidth: 2,
            ),
          ),
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: predict, // ✅ original onPressed
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.accent,
          foregroundColor: Colors.black,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          'Predict Stock', // ✅ original text
          style: GoogleFonts.syne(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  // ── Result Card ───────────────────────────────────────────────────────────
  Widget _resultCard(PredictStateSuccess state) {
    return Container(
      width: double.infinity, // ✅ original
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.greenColor.withOpacity(0.25)),
      ),
      child: Column(
        children: [
          // Header row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.greenColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Next Price Prediction', // ✅ original label
                style: GoogleFonts.syne(
                  color: AppColors.muted,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Predicted value
          Text(
            state.data.ticker.toString(), // ✅ original data
            style: GoogleFonts.jetBrainsMono(
              fontSize: 36,
              color: AppColors.greenColor,
              fontWeight: FontWeight.w700,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.greenColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'AI Prediction',
              style: GoogleFonts.syne(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.greenColor,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
