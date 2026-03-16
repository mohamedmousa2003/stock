import 'package:injectable/injectable.dart';

import '../../../config/error_handling/result.dart';
import '../../data/model/response/response_last_twenty_history.dart';
import '../repositories/predict_repo.dart';

@injectable
class UseCaseLastTwentyHistory {
  final PredictRepo _predictRepo ;
  UseCaseLastTwentyHistory(this._predictRepo);

  Future<Result<ResponseLastTwentyHistory>> call(String symbol){
    return _predictRepo.getLastTwentyHistory(symbol);

  }
}