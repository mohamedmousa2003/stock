import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:stock_project/config/error_handling/result.dart';
import 'package:stock_project/features/data/data_source/remote_predict_data_source.dart';
import 'package:stock_project/features/data/model/request/price_body_request.dart';
import 'package:stock_project/features/data/model/response/response_last_five_prices.dart';
import 'package:stock_project/features/data/model/response/response_last_twenty_history.dart';
import 'package:stock_project/features/data/model/response/response_predict_model.dart';

import '../../../config/api/api_client.dart';
import '../../../config/error_handling/execute_api.dart';

@Injectable(as: RemotePredictDataSource)
class RemotePredictDataSourceImpl implements RemotePredictDataSource{
  final ApiClient _apiClient;

  RemotePredictDataSourceImpl(this._apiClient);

  @override
  Future<Result<ResponsePredictModel>> predictStock(String symbol,  List<double> prices,) async{
    final body = PriceBodyRequest(
      prices: prices,
    );
    return executeApi<ResponsePredictModel>(() async {
      var response = await _apiClient.predictStock(
          symbol,
         body,
      );
      return response;
    });

  }

  @override
  Future<Result<ResponseLastFivePrices>> getLastFiveAdjusted(String symbol) async{
    return executeApi<ResponseLastFivePrices>(() async {
      var response = await _apiClient.getLastFiveAdjusted(symbol);
      return response;
    });
  }

  @override
  Future<Result<ResponseLastTwentyHistory>> getLastTwentyHistory(String symbol) {
    return executeApi<ResponseLastTwentyHistory>(() async {
      var response = await _apiClient.getLastTwentyHistory(symbol);
      return response;
    });
  }

}