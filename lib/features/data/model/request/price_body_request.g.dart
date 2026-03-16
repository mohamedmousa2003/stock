// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'price_body_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PriceBodyRequest _$PriceBodyRequestFromJson(Map<String, dynamic> json) =>
    PriceBodyRequest(
      prices: (json['prices'] as List<dynamic>?)
          ?.map((e) => (e as num).toDouble())
          .toList(),
    );

Map<String, dynamic> _$PriceBodyRequestToJson(PriceBodyRequest instance) =>
    <String, dynamic>{'prices': instance.prices};
