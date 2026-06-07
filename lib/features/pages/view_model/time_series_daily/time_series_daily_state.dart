part of 'time_series_daily_cubit.dart';

sealed class TimeSeriesDailyState extends Equatable {
  const TimeSeriesDailyState();

  @override
  List<Object> get props => [];
}

final class TimeSeriesDailyInitial extends TimeSeriesDailyState {}

final class TimeSeriesDailyLoading extends TimeSeriesDailyState {}

final class TimeSeriesDailyLoaded extends TimeSeriesDailyState {
  final TimeSeriesDailyEntity data;

  const TimeSeriesDailyLoaded(this.data);

  @override
  List<Object> get props => [data];
}

final class TimeSeriesDailyError extends TimeSeriesDailyState {
  final String message;

  const TimeSeriesDailyError(this.message);

  @override
  List<Object> get props => [message];
}
