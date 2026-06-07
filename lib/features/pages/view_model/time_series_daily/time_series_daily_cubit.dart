import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:stock_project/config/error_handling/result.dart';

import '../../../domain/entitys/time_series_daily_entity.dart';
import '../../../domain/use_case/time_series_daily_use_case.dart';

part 'time_series_daily_state.dart';

@injectable
class TimeSeriesDailyCubit extends Cubit<TimeSeriesDailyState> {
  TimeSeriesDailyCubit(this._timeSeriesDailyUseCase)
    : super(TimeSeriesDailyInitial());
  final TimeSeriesDailyUseCase _timeSeriesDailyUseCase;

  Future<void> getTimeSeriesDaily(
    String symbol,
    String apikey,
    String function,
  ) async {
    emit(TimeSeriesDailyLoading());
    final result = await _timeSeriesDailyUseCase.getTimeSeriesDaily(
      symbol,
      apikey,
      function,
    );
    switch (result) {
      case Success<TimeSeriesDailyEntity>():
        emit(TimeSeriesDailyLoaded(result.data));
      case Failure<TimeSeriesDailyEntity>():
        emit(TimeSeriesDailyError(result.errorMessage));
    }
  }
}
