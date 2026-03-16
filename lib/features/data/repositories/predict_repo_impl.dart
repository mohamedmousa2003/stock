import 'package:injectable/injectable.dart';
import 'package:stock_project/config/error_handling/result.dart';
import 'package:stock_project/features/data/model/response/response_last_twenty_history.dart';
import 'package:stock_project/features/data/model/response/response_predict_model.dart';
import 'package:stock_project/features/domain/repositories/predict_repo.dart';

import '../data_source/remote_predict_data_source.dart';
import '../model/response/response_last_five_prices.dart';

@Injectable(as: PredictRepo)
class PredictRepoImpl implements PredictRepo {
  final RemotePredictDataSource _remotePredictDataSource;
  PredictRepoImpl(this._remotePredictDataSource);

  @override
  Future<Result<ResponsePredictModel>> predictStock(
    String symbol,
    List<double> prices,
  ) async {
    final response = await _remotePredictDataSource.predictStock(
      symbol,
      prices,
    );
    switch (response) {
      case Success<ResponsePredictModel>():
        return Success(response.data);
      case Failure<ResponsePredictModel>():
        return Failure(response.errorMessage);
    }
  }

  @override
  Future<Result<ResponseLastFivePrices>> getLastFiveAdjusted(
    String symbol,
  ) async {
    final response = await _remotePredictDataSource.getLastFiveAdjusted(symbol);
    switch (response) {
      case Success<ResponseLastFivePrices>():
        return Success(response.data);
      case Failure<ResponseLastFivePrices>():
        return Failure(response.errorMessage);
    }
  }

  @override
  Future<Result<ResponseLastTwentyHistory>> getLastTwentyHistory(
    String symbol,
  ) async {
    final response = await _remotePredictDataSource.getLastTwentyHistory(
      symbol,
    );
    switch (response) {
      case Success<ResponseLastTwentyHistory>():
        return Success(response.data);
      case Failure<ResponseLastTwentyHistory>():
        return Failure(response.errorMessage);
    }
  }
}
