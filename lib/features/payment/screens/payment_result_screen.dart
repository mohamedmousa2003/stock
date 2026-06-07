import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:stock_project/core/utils/app_string.dart';

import '../../../config/cache/shared_preferences/purchase_history_storage.dart';
import '../../../core/custom_widget/custom_button.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_text_style.dart';
import '../models/stock_purchase.dart';

class PaymentResultScreen extends StatefulWidget {
  const PaymentResultScreen({
    super.key,
    required this.stockName,
    required this.stockPrice,
    required this.quantity,
    required this.purchaseDate,
    this.currencyCode = 'USD',
    this.localeName = 'en_US',
    this.onBackToHome,
    this.onViewPurchases,
  });

  final String stockName;
  final double stockPrice;
  final int quantity;
  final DateTime purchaseDate;

  final String currencyCode;
  final String localeName;

  final VoidCallback? onBackToHome;

  /// مهم نخليها Future عشان نستنى الحفظ
  final Future<void> Function()? onViewPurchases;

  @override
  State<PaymentResultScreen> createState() => _PaymentResultScreenState();
}

class _PaymentResultScreenState extends State<PaymentResultScreen> {
  late final Future<void> _persistedPurchase;

  @override
  void initState() {
    super.initState();

    _persistedPurchase = PurchaseHistoryStorage.appendPurchase(
      StockPurchase(
        stockName: widget.stockName,
        stockPrice: widget.stockPrice,
        quantity: widget.quantity,
        purchaseDate: widget.purchaseDate,
        currencyCode: widget.currencyCode,
        localeName: widget.localeName,
      ),
    );
  }

  double get _totalPrice => widget.stockPrice * widget.quantity;

  String _formatMoney(double amount) {
    return NumberFormat.simpleCurrency(
      name: widget.currencyCode,
      locale: widget.localeName,
    ).format(amount);
  }

  String _formatDate() {
    return DateFormat(
      'd MMMM y',
      widget.localeName,
    ).format(widget.purchaseDate);
  }

  void _handleBackToHome(BuildContext context) {
    if (widget.onBackToHome != null) {
      widget.onBackToHome!();
      return;
    }
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  Future<void> _onViewPurchasesPressed() async {
    await _persistedPurchase;
    if (!mounted) return;
    await widget.onViewPurchases?.call();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FadeIn(
                duration: const Duration(milliseconds: 500),
                child: ZoomIn(
                  duration: const Duration(milliseconds: 480),
                  child: _SuccessHeader(colorScheme: colorScheme),
                ),
              ),

              Gap(24.h),

              FadeInUp(
                delay: const Duration(milliseconds: 120),
                child: _InvoiceCard(
                  colorScheme: colorScheme,
                  theme: theme,
                  stockName: widget.stockName,
                  pricePerShare: _formatMoney(widget.stockPrice),
                  quantity: widget.quantity,
                  total: _formatMoney(_totalPrice),
                  purchaseDateLabel: _formatDate(),
                ),
              ),

              Gap(36.h),

              /// ✅ CustomButton من التصميم الأول
              CustomButton(
                onPressed: () => _handleBackToHome(context),
                title: AppStrings.backToHome,
              ),

              if (widget.onViewPurchases != null) ...[
                Gap(12.h),

                CustomButton(
                  onPressed: _onViewPurchasesPressed,
                  title: AppStrings.viewMyStockHistory,
                  backgroundColor: AppColors.white,
                  foregroundColor: AppColors.primaryColor,
                ),
              ],

              Gap(24.h),
            ],
          ),
        ),
      ),
    );
  }
}

class _SuccessHeader extends StatelessWidget {
  const _SuccessHeader({required this.colorScheme});

  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Container(
          width: 88.r,
          height: 88.r,
          decoration: BoxDecoration(
            color: const Color(0xFFE8F5E9),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.green.withValues(alpha: 0.12),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Icon(
            Icons.check_rounded,
            size: 48.sp,
            color: const Color(0xFF2E7D32),
          ),
        ),
        Gap(18.h),
        Text(
          AppStrings.paymentSuccessful,
          textAlign: TextAlign.center,
          style: GoogleFonts.aclonica(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: AppColors.primaryColor,
            letterSpacing: -0.2,
          ),
        ),
        Gap(8.h),
        Text(
          AppStrings.stockPurchase,
          textAlign: TextAlign.center,
          style: GoogleFonts.elMessiri(
            fontSize: 16,
            color: AppColors.black,
            letterSpacing: -0.2,
          ),
        ),
      ],
    );
  }
}

class _InvoiceCard extends StatelessWidget {
  const _InvoiceCard({
    required this.colorScheme,
    required this.theme,
    required this.stockName,
    required this.pricePerShare,
    required this.quantity,
    required this.total,
    required this.purchaseDateLabel,
  });

  final ColorScheme colorScheme;
  final ThemeData theme;
  final String stockName;
  final String pricePerShare;
  final int quantity;
  final String total;
  final String purchaseDateLabel;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
        side: BorderSide(color: Colors.black.withValues(alpha: 0.04)),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(20.w, 22.h, 20.w, 20.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.receipt_long_rounded,
                  color: AppColors.primaryColor,
                  size: 25.sp,
                ),
                Gap(8.w),
                Text(
                  AppStrings.invoice,
                  style: GoogleFonts.aclonica(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primaryColor,
                    letterSpacing: -0.2,
                  ),
                ),
              ],
            ),
            Gap(20.h),
            _InvoiceRow(
              icon: Icons.show_chart_rounded,
              label: AppStrings.stock,
              value: stockName,
            ),
            Gap(14.h),
            _InvoiceRow(
              icon: Icons.payments_outlined,
              label: 'Price per share',
              value: pricePerShare,
            ),
            Gap(14.h),
            _InvoiceRow(
              icon: Icons.numbers_rounded,
              label: 'Quantity',
              value: quantity.toString(),
            ),
            Gap(14.h),
            _InvoiceRow(
              icon: Icons.calendar_month_outlined,
              label: 'Purchase date',
              value: purchaseDateLabel,
            ),
            Gap(20.h),
            Divider(height: 1, color: Colors.black.withValues(alpha: 0.06)),
            Gap(18.h),
            _InvoiceRow(
              icon: Icons.account_balance_wallet_outlined,
              label: 'Total',
              emphasize: true,
              value: total,
            ),
          ],
        ),
      ),
    );
  }
}

class _InvoiceRow extends StatelessWidget {
  const _InvoiceRow({
    required this.icon,
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: emphasize ? 25.sp : 20.sp,
          color: emphasize
              ? AppColors.primaryColor
              : colorScheme.onSurfaceVariant,
        ),
        Gap(10.w),
        Expanded(
          child: Text(
            label,
            style: emphasize
                ? GoogleFonts.aclonica(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  )
                : AppTextStyles.regular20,
          ),
        ),
        Gap(12.w),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: emphasize
                ? GoogleFonts.aclonica(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  )
                : AppTextStyles.regular20,
          ),
        ),
      ],
    );
  }
}
