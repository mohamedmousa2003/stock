import 'package:injectable/injectable.dart';

import '../../../config/error_handling/result.dart';
import '../../data/model/response/response_last_five_prices.dart';
import '../repositories/predict_repo.dart';

@injectable
class UseCaseLastFiveAdjusted {
  final PredictRepo _predictRepo;
  UseCaseLastFiveAdjusted(this._predictRepo);

  Future<Result<ResponseLastFivePrices>> call(String symbol)async{
    final response = await _predictRepo.getLastFiveAdjusted(symbol);
    return response;

  }
}