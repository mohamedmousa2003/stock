import 'package:equatable/equatable.dart';

class TimeSeriesEntity extends Equatable {
  final String? date;

  const TimeSeriesEntity(
    this.date,
    this.open,
    this.high,
    this.low,
    this.close,
    this.volume,
  );

  final String? open;
  final String? high;
  final String? low;
  final String? close;
  final String? volume;

  @override
  List<Object?> get props => [date, open, high, low, close, volume];
}
