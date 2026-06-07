import 'package:flutter/material.dart';

class ScoreWidget extends StatelessWidget {
  final double score;
  final Color color;

  const ScoreWidget({super.key, required this.score, required this.color});

  @override
  Widget build(BuildContext context) {
    return Text(score.toStringAsFixed(2), style: TextStyle(color: color));
  }
}
