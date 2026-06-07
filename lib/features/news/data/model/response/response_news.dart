import 'package:json_annotation/json_annotation.dart';

part 'response_news.g.dart';

@JsonSerializable()
class ResponseNews {
  @JsonKey(name: "items")
  final String? items;
  @JsonKey(name: "sentiment_score_definition")
  final String? sentimentScoreDefinition;
  @JsonKey(name: "relevance_score_definition")
  final String? relevanceScoreDefinition;
  @JsonKey(name: "feed")
  final List<Feed>? feed;

  ResponseNews({
    this.items,
    this.sentimentScoreDefinition,
    this.relevanceScoreDefinition,
    this.feed,
  });

  factory ResponseNews.fromJson(Map<String, dynamic> json) {
    return _$ResponseNewsFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$ResponseNewsToJson(this);
  }
}

@JsonSerializable()
class Feed {
  @JsonKey(name: "title")
  final String? title;
  @JsonKey(name: "url")
  final String? url;
  @JsonKey(name: "time_published")
  final String? timePublished;
  @JsonKey(name: "authors")
  final List<dynamic>? authors;
  @JsonKey(name: "summary")
  final String? summary;
  @JsonKey(name: "banner_image")
  final dynamic? bannerImage;
  @JsonKey(name: "source")
  final String? source;
  @JsonKey(name: "category_within_source")
  final String? categoryWithinSource;
  @JsonKey(name: "source_domain")
  final String? sourceDomain;
  @JsonKey(name: "topics")
  final List<Topics>? topics;
  @JsonKey(name: "overall_sentiment_score")
  final double? overallSentimentScore;
  @JsonKey(name: "overall_sentiment_label")
  final String? overallSentimentLabel;
  @JsonKey(name: "ticker_sentiment")
  final List<TickerSentiment>? tickerSentiment;

  Feed({
    this.title,
    this.url,
    this.timePublished,
    this.authors,
    this.summary,
    this.bannerImage,
    this.source,
    this.categoryWithinSource,
    this.sourceDomain,
    this.topics,
    this.overallSentimentScore,
    this.overallSentimentLabel,
    this.tickerSentiment,
  });

  factory Feed.fromJson(Map<String, dynamic> json) {
    return _$FeedFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$FeedToJson(this);
  }
}

@JsonSerializable()
class Topics {
  @JsonKey(name: "topic")
  final String? topic;
  @JsonKey(name: "relevance_score")
  final String? relevanceScore;

  Topics({this.topic, this.relevanceScore});

  factory Topics.fromJson(Map<String, dynamic> json) {
    return _$TopicsFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$TopicsToJson(this);
  }
}

@JsonSerializable()
class TickerSentiment {
  @JsonKey(name: "ticker")
  final String? ticker;
  @JsonKey(name: "relevance_score")
  final String? relevanceScore;
  @JsonKey(name: "ticker_sentiment_score")
  final String? tickerSentimentScore;
  @JsonKey(name: "ticker_sentiment_label")
  final String? tickerSentimentLabel;

  TickerSentiment({
    this.ticker,
    this.relevanceScore,
    this.tickerSentimentScore,
    this.tickerSentimentLabel,
  });

  factory TickerSentiment.fromJson(Map<String, dynamic> json) {
    return _$TickerSentimentFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$TickerSentimentToJson(this);
  }
}
