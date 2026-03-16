import 'package:json_annotation/json_annotation.dart';

part 'response_last_five_prices.g.dart';

@JsonSerializable()
class ResponseLastFivePrices {
  @JsonKey(name: "ticker")
  final String? ticker;
  @JsonKey(name: "last_5_prices")
  final List<double>? last5Prices;

  ResponseLastFivePrices ({
    this.ticker,
    this.last5Prices,
  });

  factory ResponseLastFivePrices.fromJson(Map<String, dynamic> json) {
    return _$ResponseLastFivePricesFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$ResponseLastFivePricesToJson(this);
  }
}


