import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stock_project/core/custom_widget/custom_button.dart';
import 'package:stock_project/core/utils/app_string.dart';

import '../../../config/cache/shared_preferences/purchase_history_storage.dart';
import '../../../core/utils/app_colors.dart';
import '../models/stock_purchase.dart';
import '../view_model/stock_payment_logic.dart';
import 'payment_result_screen.dart';
import 'purchased_stocks_screen.dart';

class StockPaymentScreen extends StatefulWidget {
  const StockPaymentScreen({
    super.key,
    required this.orderStockName,
    required this.orderStockPrice,
    required this.orderQuantity,
  });

  final String orderStockName;
  final double orderStockPrice;
  final int orderQuantity;

  @override
  State<StockPaymentScreen> createState() => _StockPaymentScreenState();
}

class _StockPaymentScreenState extends State<StockPaymentScreen> {
  final _cardNumberController = TextEditingController();
  final _expiryController = TextEditingController();
  final _cvvController = TextEditingController();
  final _nameController = TextEditingController();

  bool _isProcessing = false;
  String? _errorMessage;

  @override
  void dispose() {
    _cardNumberController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  double get _orderTotal => StockPaymentLogic.orderTotal(
    widget.orderStockPrice,
    widget.orderQuantity,
  );

  CardPaymentInput get _cardInput => CardPaymentInput(
    nameOnCard: _nameController.text,
    cardNumber: _cardNumberController.text,
    expiry: _expiryController.text,
    cvv: _cvvController.text,
  );

  Future<void> _onPayPressed() async {
    FocusScope.of(context).unfocus();
    setState(() => _errorMessage = null);

    final validationError = StockPaymentLogic.validate(_cardInput);
    if (validationError != null) {
      setState(() => _errorMessage = validationError);
      return;
    }

    setState(() => _isProcessing = true);

    try {
      await StockPaymentLogic.simulateRemoteCharge();
      if (!mounted) return;

      final completedAt = DateTime.now();

      await Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (_) => PaymentResultScreen(
            stockName: widget.orderStockName,
            stockPrice: widget.orderStockPrice,
            quantity: widget.orderQuantity,
            purchaseDate: completedAt,
            currencyCode: 'USD',

            onViewPurchases: () async {
              final navigator = Navigator.of(context);

              final purchases =
                  await PurchaseHistoryStorage.loadPurchasesNewestFirst();

              if (!mounted) return;

              await navigator.push<void>(
                MaterialPageRoute<void>(
                  builder: (_) => PurchasedStocksScreen(
                    purchases: List<StockPurchase>.unmodifiable(purchases),
                  ),
                ),
              );
            },
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.payment)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              /// Order Summary
              Text(
                AppStrings.orderSummary,
                style: GoogleFonts.aclonica(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primaryColor,
                ),
              ),

              Gap(12.h),

              Card(
                elevation: 0,
                color: colorScheme.surfaceContainerHighest.withValues(
                  alpha: 0.35,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    children: [
                      _SummaryRow(
                        label: AppStrings.stock,
                        value: widget.orderStockName,
                      ),
                      Gap(10.h),
                      _SummaryRow(
                        label: AppStrings.price,
                        value: StockPaymentLogic.formatUsd(
                          widget.orderStockPrice,
                        ),
                      ),
                      Gap(10.h),
                      _SummaryRow(
                        label: AppStrings.quantity,
                        value: '${widget.orderQuantity}',
                      ),
                      Gap(12.h),
                      const Divider(),
                      Gap(12.h),
                      _SummaryRow(
                        label: AppStrings.totalPrice,
                        value: StockPaymentLogic.formatUsd(_orderTotal),
                        emphasize: true,
                      ),
                    ],
                  ),
                ),
              ),

              Gap(24.h),

              /// Pay Button
              CustomButton(
                title: AppStrings.payNowWithCard,
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: AppColors.white,
                    builder: (context) {
                      return StatefulBuilder(
                        builder: (context, setStateSheet) {
                          return _buildPaymentBottomSheet(setStateSheet);
                        },
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentBottomSheet(Function setStateSheet) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 16,
          bottom: MediaQuery.of(context).viewInsets.bottom + 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 30.w,
              height: 5.h,
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.circular(30.r),
              ),
            ),

            Text(
              AppStrings.card,
              style: GoogleFonts.aclonica(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: AppColors.primaryColor,
              ),
            ),

            Gap(12.h),

            /// Name
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: AppStrings.nameOnCard,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            Gap(12.h),

            /// Card Number
            TextField(
              controller: _cardNumberController,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                _CardNumberFormatter(),
              ],
              decoration: InputDecoration(
                labelText: 'Card number',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
            ),

            Gap(12.h),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _expiryController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [_ExpiryInputFormatter()],
                    decoration: const InputDecoration(labelText: 'Expiry'),
                  ),
                ),
                Gap(12.w),
                Expanded(
                  child: TextField(
                    controller: _cvvController,
                    keyboardType: TextInputType.number,
                    obscureText: true,
                    maxLength: 4,
                    decoration: const InputDecoration(
                      labelText: 'CVV',
                      counterText: '',
                    ),
                  ),
                ),
              ],
            ),

            if (_errorMessage != null) ...[
              Gap(12.h),
              Text(_errorMessage!, style: TextStyle(color: AppColors.error)),
            ],

            Gap(24.h),

            /// Pay Button
            CustomButton(
              title: _isProcessing
                  ? "Processing..."
                  : 'Pay ${StockPaymentLogic.formatUsd(_orderTotal)}',
              onPressed: _isProcessing
                  ? null
                  : () {
                      setStateSheet(() {
                        _errorMessage = null;
                      });
                      _onPayPressed();
                    },
            ),

            Gap(12.h),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  final String label;
  final String value;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label),
        Text(
          value,
          style: TextStyle(
            fontWeight: emphasize ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}

/// Formatters
class _CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    final buf = StringBuffer();
    for (var i = 0; i < digits.length && i < 19; i++) {
      if (i > 0 && i % 4 == 0) buf.write(' ');
      buf.write(digits[i]);
    }
    final text = buf.toString();
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

class _ExpiryInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    if (digits.length > 4) digits = digits.substring(0, 4);
    final buf = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i == 2) buf.write('/');
      buf.write(digits[i]);
    }
    final text = buf.toString();
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
