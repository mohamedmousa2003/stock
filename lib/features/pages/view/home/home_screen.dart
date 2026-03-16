import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/custom_widget/wrapper_svg.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_image_svg.dart';
import '../../widget/stock_item_widget.dart';
import '../model/predict_model.dart';
import '../stock/stock_details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SvgWrapper(
                    path: AppImageSvg.logo,
                    width: 150,
                    fit: BoxFit.contain,
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF4ADE80).withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: const Color(0xFF4ADE80).withOpacity(0.25)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: const BoxDecoration(
                            color: Color(0xFF4ADE80),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Market Open',
                          style: GoogleFonts.aclonica(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF4ADE80),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ── Headline ───────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Top Predictions',
                    style: GoogleFonts.aclonica(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color:AppColors.primaryColor,
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'AI-powered stock picks for today',
                    style: GoogleFonts.aclonica(
                      fontSize: 15,
                      color: AppColors.gray,
                    ),
                  ),
                ],
              ),
            ),

            // ── Stock List (original predict + Navigator.push) ─────────────
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.only(top: 8, bottom: 24),
                itemCount: predict.length,
                itemBuilder: (context, index) {
                  final stock = predict[index];
                  return StockItemWidget(
                    stock: stock,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              StockDetailsScreenPro(symbol: stock.symbol),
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
    );
  }
}