// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_predict_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponsePredictModel _$ResponsePredictModelFromJson(
  Map<String, dynamic> json,
) => ResponsePredictModel(
  ticker: json['ticker'] as String?,
  detail: json['detail'] as String?,
  predictedNextPrice: (json['predicted_next_price'] as num?)?.toDouble(),
);

Map<String, dynamic> _$ResponsePredictModelToJson(
  ResponsePredictModel instance,
) => <String, dynamic>{
  'ticker': instance.ticker,
  'detail': instance.detail,
  'predicted_next_price': instance.predictedNextPrice,
};
