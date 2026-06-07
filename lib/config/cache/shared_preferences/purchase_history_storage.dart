import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../features/payment/models/stock_purchase.dart';

const _prefsKey = 'stock_purchase_history_v1';

/// Persists [StockPurchase] records and returns them newest-first.
abstract final class PurchaseHistoryStorage {
  static Future<List<StockPurchase>> loadPurchasesNewestFirst() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_prefsKey);
    if (raw == null || raw.isEmpty) return [];

    final decoded = jsonDecode(raw);
    if (decoded is! List) return [];

    final list = <StockPurchase>[];
    for (final item in decoded) {
      if (item is Map<String, dynamic>) {
        list.add(StockPurchase.fromJson(item));
      } else if (item is Map) {
        list.add(StockPurchase.fromJson(Map<String, dynamic>.from(item)));
      }
    }
    list.sort((a, b) => b.purchaseDate.compareTo(a.purchaseDate));
    return list;
  }

  static Future<void> appendPurchase(StockPurchase purchase) async {
    final prefs = await SharedPreferences.getInstance();
    final existing = await loadPurchasesNewestFirst();
    final updated = <StockPurchase>[purchase, ...existing];
    final encoded = jsonEncode(updated.map((p) => p.toJson()).toList());
    await prefs.setString(_prefsKey, encoded);
  }
}
