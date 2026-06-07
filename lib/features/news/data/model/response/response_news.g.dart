// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_news.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseNews _$ResponseNewsFromJson(Map<String, dynamic> json) => ResponseNews(
  items: json['items'] as String?,
  sentimentScoreDefinition: json['sentiment_score_definition'] as String?,
  relevanceScoreDefinition: json['relevance_score_definition'] as String?,
  feed: (json['feed'] as List<dynamic>?)
      ?.map((e) => Feed.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ResponseNewsToJson(ResponseNews instance) =>
    <String, dynamic>{
      'items': instance.items,
      'sentiment_score_definition': instance.sentimentScoreDefinition,
      'relevance_score_definition': instance.relevanceScoreDefinition,
      'feed': instance.feed,
    };

Feed _$FeedFromJson(Map<String, dynamic> json) => Feed(
  title: json['title'] as String?,
  url: json['url'] as String?,
  timePublished: json['time_published'] as String?,
  authors: json['authors'] as List<dynamic>?,
  summary: json['summary'] as String?,
  bannerImage: json['banner_image'],
  source: json['source'] as String?,
  categoryWithinSource: json['category_within_source'] as String?,
  sourceDomain: json['source_domain'] as String?,
  topics: (json['topics'] as List<dynamic>?)
      ?.map((e) => Topics.fromJson(e as Map<String, dynamic>))
      .toList(),
  overallSentimentScore: (json['overall_sentiment_score'] as num?)?.toDouble(),
  overallSentimentLabel: json['overall_sentiment_label'] as String?,
  tickerSentiment: (json['ticker_sentiment'] as List<dynamic>?)
      ?.map((e) => TickerSentiment.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$FeedToJson(Feed instance) => <String, dynamic>{
  'title': instance.title,
  'url': instance.url,
  'time_published': instance.timePublished,
  'authors': instance.authors,
  'summary': instance.summary,
  'banner_image': instance.bannerImage,
  'source': instance.source,
  'category_within_source': instance.categoryWithinSource,
  'source_domain': instance.sourceDomain,
  'topics': instance.topics,
  'overall_sentiment_score': instance.overallSentimentScore,
  'overall_sentiment_label': instance.overallSentimentLabel,
  'ticker_sentiment': instance.tickerSentiment,
};

Topics _$TopicsFromJson(Map<String, dynamic> json) => Topics(
  topic: json['topic'] as String?,
  relevanceScore: json['relevance_score'] as String?,
);

Map<String, dynamic> _$TopicsToJson(Topics instance) => <String, dynamic>{
  'topic': instance.topic,
  'relevance_score': instance.relevanceScore,
};

TickerSentiment _$TickerSentimentFromJson(Map<String, dynamic> json) =>
    TickerSentiment(
      ticker: json['ticker'] as String?,
      relevanceScore: json['relevance_score'] as String?,
      tickerSentimentScore: json['ticker_sentiment_score'] as String?,
      tickerSentimentLabel: json['ticker_sentiment_label'] as String?,
    );

Map<String, dynamic> _$TickerSentimentToJson(TickerSentiment instance) =>
    <String, dynamic>{
      'ticker': instance.ticker,
      'relevance_score': instance.relevanceScore,
      'ticker_sentiment_score': instance.tickerSentimentScore,
      'ticker_sentiment_label': instance.tickerSentimentLabel,
    };
