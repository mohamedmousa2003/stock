class NewsArticleModel {
  final String title;
  final String source;
  final String timePublished;
  final String summary;
  final String url;
  final String sentimentLabel;
  final double sentimentScore;
  final List<TickerSentiment> tickers;

  const NewsArticleModel({
    required this.title,
    required this.source,
    required this.timePublished,
    required this.summary,
    required this.url,
    required this.sentimentLabel,
    required this.sentimentScore,
    required this.tickers,
  });
}

class TickerSentiment {
  final String ticker;
  final double score;
  final String label;

  const TickerSentiment({
    required this.ticker,
    required this.score,
    required this.label,
  });
}
