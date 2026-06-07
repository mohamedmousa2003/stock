import 'package:json_annotation/json_annotation.dart';

part 'daily_data.g.dart';

@JsonSerializable()
class DailyData {
  @JsonKey(name: "1. open")
  final String open;

  @JsonKey(name: "2. high")
  final String high;

  @JsonKey(name: "3. low")
  final String low;

  @JsonKey(name: "4. close")
  final String close;

  @JsonKey(name: "5. volume")
  final String volume;

  DailyData({
    required this.open,
    required this.high,
    required this.low,
    required this.close,
    required this.volume,
  });

  factory DailyData.fromJson(Map<String, dynamic> json) =>
      _$DailyDataFromJson(json);

  Map<String, dynamic> toJson() => _$DailyDataToJson(this);
}
