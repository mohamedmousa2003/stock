import 'package:json_annotation/json_annotation.dart';

import 'daily_data.dart';
import 'meta_data.dart';

part 'stock_model.g.dart';

@JsonSerializable()
class StockModel {
  @JsonKey(name: "Meta Data")
  final MetaData metaData;

  @JsonKey(name: "Time Series (Daily)")
  final Map<String, DailyData> timeSeriesDaily;

  StockModel({required this.metaData, required this.timeSeriesDaily});

  factory StockModel.fromJson(Map<String, dynamic> json) =>
      _$StockModelFromJson(json);

  Map<String, dynamic> toJson() => _$StockModelToJson(this);
}
