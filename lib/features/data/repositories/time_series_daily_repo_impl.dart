import 'package:injectable/injectable.dart';
import 'package:stock_project/config/error_handling/result.dart';
import 'package:stock_project/features/data/mapper/daily_data_mapper.dart';
import 'package:stock_project/features/data/model/response/day/stock_model.dart';
import 'package:stock_project/features/domain/repositories/time_series_daily_repo.dart';

import '../../domain/entitys/time_series_daily_entity.dart';
import '../data_source/remote_time_series_daily_data_source.dart';

@LazySingleton(as: TimeSeriesDailyRepo)
class TimeSeriesDailyRepoImpl implements TimeSeriesDailyRepo {
  final RemoteTimeSeriesDailyDataSource _remoteTimeSeriesDailyDataSource;

  TimeSeriesDailyRepoImpl(this._remoteTimeSeriesDailyDataSource);

  @override
  Future<Result<TimeSeriesDailyEntity>> getStockData(
    String symbol,
    String apikey,
    String function,
  ) async {
    final response = await _remoteTimeSeriesDailyDataSource.getStockData(
      symbol,
      apikey,
      function,
    );

    switch (response) {
      case Success<StockModel>(data: final data):
        final entity = data.toEntity();
        return Success(entity);

      case Failure<StockModel>(errorMessage: final error):
        return Failure(error);
    }
  }
}
