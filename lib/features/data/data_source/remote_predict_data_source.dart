import 'package:stock_project/config/error_handling/result.dart';
import '../model/response/response_last_five_prices.dart';
import '../model/response/response_last_twenty_history.dart';
import '../model/response/response_predict_model.dart';

abstract interface class RemotePredictDataSource {
  Future<Result<ResponsePredictModel>> predictStock(String symbol,  List<double> prices);
  Future<Result<ResponseLastFivePrices>> getLastFiveAdjusted(String symbol);
  Future<Result<ResponseLastTwentyHistory>> getLastTwentyHistory(String symbol);
}