import 'package:intl/intl.dart';

/// Raw values from the card form (any formatting allowed; logic strips as needed).
class CardPaymentInput {
  const CardPaymentInput({
    required this.nameOnCard,
    required this.cardNumber,
    required this.expiry,
    required this.cvv,
  });

  final String nameOnCard;
  final String cardNumber;
  final String expiry;
  final String cvv;
}

/// Card validation, order math, and simulated PSP delay — no Flutter imports.
abstract final class StockPaymentLogic {
  static String digitsOnly(String s) => s.replaceAll(RegExp(r'\D'), '');

  static double orderTotal(double pricePerShare, int quantity) =>
      pricePerShare * quantity;

  static String formatUsd(double amount) {
    return NumberFormat.simpleCurrency(
      name: 'USD',
      locale: 'en',
    ).format(amount);
  }

  /// Returns a user-visible error string, or `null` if the input is valid.
  static String? validate(CardPaymentInput input, {DateTime? referenceDate}) {
    final now = referenceDate ?? DateTime.now();
    final name = input.nameOnCard.trim();
    if (name.length < 3) return 'Enter the name on the card.';

    final card = digitsOnly(input.cardNumber);
    if (card.length < 13 || card.length > 19)
      return 'Card number looks invalid.';
    if (!_luhnValid(card)) return 'Card number failed validation.';

    if (!_expiryIsFuture(input.expiry, now)) {
      return 'Expiry must be MM/YY and in the future.';
    }

    final cvv = digitsOnly(input.cvv);
    if (cvv.length < 3 || cvv.length > 4) return 'CVV must be 3 or 4 digits.';

    return null;
  }

  /// Simulated gateway round-trip. Replace with your PSP client.
  static Future<void> simulateRemoteCharge() async {
    await Future<void>.delayed(const Duration(milliseconds: 1600));
  }

  static bool _luhnValid(String digits) {
    if (digits.length < 13) return false;
    var sum = 0;
    var alternate = false;
    for (var i = digits.length - 1; i >= 0; i--) {
      var n = int.parse(digits[i]);
      if (alternate) {
        n *= 2;
        if (n > 9) n -= 9;
      }
      sum += n;
      alternate = !alternate;
    }
    return sum % 10 == 0;
  }

  static bool _expiryIsFuture(String raw, DateTime today) {
    final m = RegExp(r'^(\d{2})/(\d{2})$').firstMatch(raw.trim());
    if (m == null) return false;
    final mm = int.tryParse(m.group(1)!);
    final yy = int.tryParse(m.group(2)!);
    if (mm == null || yy == null || mm < 1 || mm > 12) return false;
    final year = 2000 + yy;
    final lastDay = DateTime(year, mm + 1, 0);
    return !lastDay.isBefore(DateTime(today.year, today.month, today.day));
  }
}
