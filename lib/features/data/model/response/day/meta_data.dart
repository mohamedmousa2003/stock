import 'package:json_annotation/json_annotation.dart';

part 'meta_data.g.dart';

@JsonSerializable()
class MetaData {
  @JsonKey(name: "1. Information")
  final String information;

  @JsonKey(name: "2. Symbol")
  final String symbol;

  @JsonKey(name: "3. Last Refreshed")
  final String lastRefreshed;

  @JsonKey(name: "4. Output Size")
  final String outputSize;

  @JsonKey(name: "5. Time Zone")
  final String timeZone;

  MetaData({
    required this.information,
    required this.symbol,
    required this.lastRefreshed,
    required this.outputSize,
    required this.timeZone,
  });

  factory MetaData.fromJson(Map<String, dynamic> json) =>
      _$MetaDataFromJson(json);

  Map<String, dynamic> toJson() => _$MetaDataToJson(this);
}
