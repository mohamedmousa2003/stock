import 'package:equatable/equatable.dart';

class TimeSeriesDailyEntity extends Equatable {
  final String? lastRefreshed;
  final String? open;
  final String? high;
  final String? low;
  final String? close;
  final String? volume;

  const TimeSeriesDailyEntity(
    this.lastRefreshed,
    this.open,
    this.high,
    this.low,
    this.close,
    this.volume,
  );

  @override
  List<Object?> get props => [lastRefreshed, open, high, low, close, volume];
}
