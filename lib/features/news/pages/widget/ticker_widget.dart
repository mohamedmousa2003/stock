import 'package:flutter/material.dart';

import '../../data/model/response/response_news.dart';

class TickerWidget extends StatelessWidget {
  final TickerSentiment data;

  const TickerWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      child: Text(data.ticker ?? ''),
    );
  }
}
