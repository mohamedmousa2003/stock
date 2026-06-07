import 'package:stock_project/config/error_handling/result.dart';

import '../entitys/time_series_daily_entity.dart';

abstract interface class TimeSeriesDailyRepo {
  Future<Result<TimeSeriesDailyEntity>> getStockData(
    String symbol,
    String apikey,
    String function,
  );
}
