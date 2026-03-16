import 'package:json_annotation/json_annotation.dart';

part 'price_body_request.g.dart';

@JsonSerializable()
class PriceBodyRequest {
  @JsonKey(name: "prices")
  final List<double>? prices;

  PriceBodyRequest ({
    this.prices,
  });

  factory PriceBodyRequest.fromJson(Map<String, dynamic> json) {
    return _$PriceBodyRequestFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$PriceBodyRequestToJson(this);
  }
}


