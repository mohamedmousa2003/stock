// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DailyData _$DailyDataFromJson(Map<String, dynamic> json) => DailyData(
  open: json['1. open'] as String,
  high: json['2. high'] as String,
  low: json['3. low'] as String,
  close: json['4. close'] as String,
  volume: json['5. volume'] as String,
);

Map<String, dynamic> _$DailyDataToJson(DailyData instance) => <String, dynamic>{
  '1. open': instance.open,
  '2. high': instance.high,
  '3. low': instance.low,
  '4. close': instance.close,
  '5. volume': instance.volume,
};
