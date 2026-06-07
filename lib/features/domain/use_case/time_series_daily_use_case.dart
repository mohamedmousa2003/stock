import 'package:injectable/injectable.dart';
import 'package:stock_project/features/domain/entitys/time_series_daily_entity.dart';

import '../../../config/error_handling/result.dart';
import '../repositories/time_series_daily_repo.dart';

@injectable
class TimeSeriesDailyUseCase {
  final TimeSeriesDailyRepo _timeSeriesDailyRepo;

  TimeSeriesDailyUseCase(this._timeSeriesDailyRepo);

  Future<Result<TimeSeriesDailyEntity>> getTimeSeriesDaily(
    String symbol,
    String apikey,
    String function,
  ) async {
    return await _timeSeriesDailyRepo.getStockData(symbol, apikey, function);
  }
}
