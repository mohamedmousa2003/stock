import '../../domain/entitys/time_series_daily_entity.dart';
import '../model/response/day/stock_model.dart';

extension StockMapper on StockModel {
  TimeSeriesDailyEntity toEntity() {
    // 🔥 نجيب آخر تاريخ
    final sortedKeys = timeSeriesDaily.keys.toList()
      ..sort((a, b) => b.compareTo(a));

    final latestDate = sortedKeys.first;
    final latestData = timeSeriesDaily[latestDate];

    return TimeSeriesDailyEntity(
      metaData.lastRefreshed,
      latestData?.open,
      latestData?.high,
      latestData?.low,
      latestData?.close,
      latestData?.volume,
    );
  }
}
