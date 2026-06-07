import 'package:stock_project/config/error_handling/result.dart';

import '../model/response/day/stock_model.dart';

abstract interface class RemoteTimeSeriesDailyDataSource {
  Future<Result<StockModel>> getStockData(
    String symbol,
    String apikey,
    String function,
  );
}
