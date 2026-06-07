class StockPurchase {
  const StockPurchase({
    required this.stockName,
    required this.stockPrice,
    required this.quantity,
    required this.purchaseDate,
    this.currencyCode = 'USD',
    this.localeName = 'en_US',
  });

  final String stockName;
  final double stockPrice;
  final int quantity;
  final DateTime purchaseDate;

  final String currencyCode;
  final String localeName;

  double get totalPrice => stockPrice * quantity;

  Map<String, dynamic> toJson() => {
    'stockName': stockName,
    'stockPrice': stockPrice,
    'quantity': quantity,
    'purchaseDate': purchaseDate.toIso8601String(),
    'currencyCode': currencyCode,
    'localeName': localeName,
  };

  factory StockPurchase.fromJson(Map<String, dynamic> json) {
    return StockPurchase(
      stockName: json['stockName'] as String,
      stockPrice: (json['stockPrice'] as num).toDouble(),
      quantity: (json['quantity'] as num).toInt(),
      purchaseDate: DateTime.parse(json['purchaseDate'] as String),
      currencyCode: json['currencyCode'] as String? ?? 'USD',
      localeName: json['localeName'] as String? ?? 'en_US',
    );
  }
}
