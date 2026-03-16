// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_last_twenty_history.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseLastTwentyHistory _$ResponseLastTwentyHistoryFromJson(
  Map<String, dynamic> json,
) => ResponseLastTwentyHistory(
  ticker: json['ticker'] as String?,
  last20: (json['last_20'] as List<dynamic>?)
      ?.map((e) => Last20.fromJson(e as Map<String, dynamic>))
      .toList(),
  recommendation: json['recommendation'] as String?,
);

Map<String, dynamic> _$ResponseLastTwentyHistoryToJson(
  ResponseLastTwentyHistory instance,
) => <String, dynamic>{
  'ticker': instance.ticker,
  'last_20': instance.last20,
  'recommendation': instance.recommendation,
};

Last20 _$Last20FromJson(Map<String, dynamic> json) => Last20(
  date: json['date'] as String?,
  price: (json['price'] as num?)?.toDouble(),
);

Map<String, dynamic> _$Last20ToJson(Last20 instance) => <String, dynamic>{
  'date': instance.date,
  'price': instance.price,
};
