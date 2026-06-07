import 'package:flutter/material.dart';
import 'package:stock_project/features/news/pages/widget/score_widget.dart';

import '../../data/model/response/response_news.dart';
import 'news_meta_section.dart';
import 'sentiment_chip.dart';
import 'ticker_widget.dart';

class NewsCard extends StatelessWidget {
  final Feed news;

  const NewsCard({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    final color = _sentimentColor(news.overallSentimentLabel);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 12),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// IMAGE
          if (news.bannerImage != null)
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              child: Image.network(
                news.bannerImage,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// SOURCE + TIME
                Row(
                  children: [
                    Text(
                      news.source ?? '',
                      style: const TextStyle(fontSize: 12),
                    ),
                    const Spacer(),
                    Text(
                      _format(news.timePublished),
                      style: const TextStyle(fontSize: 11),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                /// TITLE
                Text(
                  news.title ?? '',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                /// SUMMARY
                Text(
                  news.summary ?? '',
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 10),

                /// SENTIMENT + SCORE
                Row(
                  children: [
                    SentimentChip(
                      text: news.overallSentimentLabel ?? '',
                      color: color,
                    ),
                    const SizedBox(width: 8),
                    ScoreWidget(
                      score: news.overallSentimentScore ?? 0,
                      color: color,
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                /// TOPICS
                if (news.topics != null)
                  Wrap(
                    spacing: 6,
                    children: news.topics!
                        .map((e) => TagWidget(text: e.topic ?? ''))
                        .toList(),
                  ),

                const SizedBox(height: 10),

                /// AUTHORS
                if (news.authors != null)
                  Text(
                    "Authors: ${news.authors!.join(", ")}",
                    style: const TextStyle(fontSize: 12),
                  ),

                const SizedBox(height: 10),

                /// TICKERS
                if (news.tickerSentiment != null)
                  Wrap(
                    spacing: 6,
                    children: news.tickerSentiment!
                        .map((e) => TickerWidget(data: e))
                        .toList(),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _sentimentColor(String? label) {
    switch ((label ?? '').toLowerCase()) {
      case "bullish":
        return Colors.green;
      case "bearish":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _format(String? t) {
    if (t == null || t.length < 8) return '';
    return "${t.substring(0, 4)}-${t.substring(4, 6)}-${t.substring(6, 8)}";
  }
}
