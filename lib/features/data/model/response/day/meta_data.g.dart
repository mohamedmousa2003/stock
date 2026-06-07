// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meta_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MetaData _$MetaDataFromJson(Map<String, dynamic> json) => MetaData(
  information: json['1. Information'] as String,
  symbol: json['2. Symbol'] as String,
  lastRefreshed: json['3. Last Refreshed'] as String,
  outputSize: json['4. Output Size'] as String,
  timeZone: json['5. Time Zone'] as String,
);

Map<String, dynamic> _$MetaDataToJson(MetaData instance) => <String, dynamic>{
  '1. Information': instance.information,
  '2. Symbol': instance.symbol,
  '3. Last Refreshed': instance.lastRefreshed,
  '4. Output Size': instance.outputSize,
  '5. Time Zone': instance.timeZone,
};
