import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';

import '../models/stock_purchase.dart';

/// Display-only screen that lists all purchased stocks (no view_model logic).
class PurchasedStocksScreen extends StatelessWidget {
  const PurchasedStocksScreen({
    super.key,
    required this.purchases,
    this.title = 'My Stocks',
    this.emptyMessage = 'No purchases yet.',
  });

  final List<StockPurchase> purchases;
  final String title;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),
      appBar: AppBar(title: Text(title)),
      body: SafeArea(
        child: purchases.isEmpty
            ? Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Text(
                    emptyMessage,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              )
            : ListView.separated(
                padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 20.h),
                itemCount: purchases.length,
                separatorBuilder: (context, index) => Gap(12.h),
                itemBuilder: (context, index) {
                  final p = purchases[index];
                  final money = NumberFormat.simpleCurrency(
                    name: p.currencyCode,
                    locale: p.localeName,
                  );
                  final date = DateFormat(
                    'd MMMM y',
                    p.localeName,
                  ).format(p.purchaseDate);

                  return Card(
                    elevation: 0,
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18.r),
                      side: BorderSide(
                        color: Colors.black.withValues(alpha: 0.04),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.show_chart_rounded,
                                color: colorScheme.primary,
                              ),
                              Gap(10.w),
                              Expanded(
                                child: Text(
                                  p.stockName,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10.w,
                                  vertical: 6.h,
                                ),
                                decoration: BoxDecoration(
                                  color: colorScheme.primary.withValues(
                                    alpha: 0.08,
                                  ),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  'x${p.quantity}',
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: colorScheme.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Gap(14.h),
                          _InfoRow(
                            icon: Icons.payments_outlined,
                            label: 'Price / share',
                            value: money.format(p.stockPrice),
                          ),
                          Gap(10.h),
                          _InfoRow(
                            icon: Icons.account_balance_wallet_outlined,
                            label: 'Total',
                            value: money.format(p.totalPrice),
                            emphasize: true,
                          ),
                          Gap(10.h),
                          _InfoRow(
                            icon: Icons.calendar_month_outlined,
                            label: 'Purchase date',
                            value: date,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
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
      children: [
        Icon(icon, size: 18.sp, color: colorScheme.onSurfaceVariant),
        Gap(10.w),
        Expanded(
          child: Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        Text(
          value,
          style:
              (emphasize
                      ? theme.textTheme.titleSmall
                      : theme.textTheme.bodyLarge)
                  ?.copyWith(
                    fontWeight: emphasize ? FontWeight.w800 : FontWeight.w600,
                    color: emphasize ? colorScheme.primary : null,
                  ),
        ),
      ],
    );
  }
}
