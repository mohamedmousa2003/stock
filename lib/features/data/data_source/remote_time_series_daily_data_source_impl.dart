import 'package:injectable/injectable.dart';
import 'package:stock_project/config/error_handling/result.dart';
import 'package:stock_project/features/data/data_source/remote_time_series_daily_data_source.dart';
import 'package:stock_project/features/data/model/response/day/stock_model.dart';

import '../../../config/api/api_client.dart';
import '../../../config/error_handling/execute_api.dart';

@LazySingleton(as: RemoteTimeSeriesDailyDataSource)
class RemoteTimeSeriesDailyDataSourceImpl
    implements RemoteTimeSeriesDailyDataSource {
  final AuthApiClient _timeApiClient;

  RemoteTimeSeriesDailyDataSourceImpl(this._timeApiClient);

  @override
  Future<Result<StockModel>> getStockData(
    String symbol,
    String apikey,
    String function,
  ) {
    return executeApi<StockModel>(() async {
      var response = await _timeApiClient.predictStock(
        function,
        symbol,
        apikey,
      );
      return response;
    });
  }
}
