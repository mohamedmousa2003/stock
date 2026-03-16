import 'package:json_annotation/json_annotation.dart';

part 'response_last_twenty_history.g.dart';

@JsonSerializable()
class ResponseLastTwentyHistory {
  @JsonKey(name: "ticker")
  final String? ticker;
  @JsonKey(name: "last_20")
  final List<Last20>? last20;
  @JsonKey(name: "recommendation")
  final String? recommendation;

  ResponseLastTwentyHistory ({
    this.ticker,
    this.last20,
    this.recommendation,
  });

  factory ResponseLastTwentyHistory.fromJson(Map<String, dynamic> json) {
    return _$ResponseLastTwentyHistoryFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$ResponseLastTwentyHistoryToJson(this);
  }
}

@JsonSerializable()
class Last20 {
  @JsonKey(name: "date")
  final String? date;
  @JsonKey(name: "price")
  final double? price;

  Last20 ({
    this.date,
    this.price,
  });

  factory Last20.fromJson(Map<String, dynamic> json) {
    return _$Last20FromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$Last20ToJson(this);
  }
}


