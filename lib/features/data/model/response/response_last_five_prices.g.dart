// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_last_five_prices.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseLastFivePrices _$ResponseLastFivePricesFromJson(
  Map<String, dynamic> json,
) => ResponseLastFivePrices(
  ticker: json['ticker'] as String?,
  last5Prices: (json['last_5_prices'] as List<dynamic>?)
      ?.map((e) => (e as num).toDouble())
      .toList(),
);

Map<String, dynamic> _$ResponseLastFivePricesToJson(
  ResponseLastFivePrices instance,
) => <String, dynamic>{
  'ticker': instance.ticker,
  'last_5_prices': instance.last5Prices,
};
