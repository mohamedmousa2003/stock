import 'package:json_annotation/json_annotation.dart';

part 'response_predict_model.g.dart';

@JsonSerializable()
class ResponsePredictModel {
  @JsonKey(name: "ticker")
  final String? ticker;
  @JsonKey(name: "detail")
  final String? detail;
  @JsonKey(name: "predicted_next_price")
  final double? predictedNextPrice;

  ResponsePredictModel ({
    this.ticker,
    this.detail,
    this.predictedNextPrice,
  });

  factory ResponsePredictModel.fromJson(Map<String, dynamic> json) {
    return _$ResponsePredictModelFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$ResponsePredictModelToJson(this);
  }
}


