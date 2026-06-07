// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StockModel _$StockModelFromJson(Map<String, dynamic> json) => StockModel(
  metaData: MetaData.fromJson(json['Meta Data'] as Map<String, dynamic>),
  timeSeriesDaily: (json['Time Series (Daily)'] as Map<String, dynamic>).map(
    (k, e) => MapEntry(k, DailyData.fromJson(e as Map<String, dynamic>)),
  ),
);

Map<String, dynamic> _$StockModelToJson(StockModel instance) =>
    <String, dynamic>{
      'Meta Data': instance.metaData,
      'Time Series (Daily)': instance.timeSeriesDaily,
    };
