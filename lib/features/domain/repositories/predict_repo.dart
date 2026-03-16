import 'package:stock_project/config/error_handling/result.dart';

import '../../data/model/response/response_last_five_prices.dart';
import '../../data/model/response/response_last_twenty_history.dart';
import '../../data/model/response/response_predict_model.dart';

abstract interface class PredictRepo {
Future<Result<ResponsePredictModel>> predictStock(String symbol,  List<double> prices);
Future<Result<ResponseLastFivePrices>> getLastFiveAdjusted(String symbol);
Future<Result<ResponseLastTwentyHistory>> getLastTwentyHistory(String symbol);
}