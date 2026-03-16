import 'package:injectable/injectable.dart';
import '../../../config/error_handling/result.dart';
import '../../data/model/response/response_predict_model.dart';
import '../repositories/predict_repo.dart';

@injectable
class UseCasePredict {
  final PredictRepo _predictRepo;

  UseCasePredict(this._predictRepo);

  Future<Result<ResponsePredictModel>> call(String symbol, List<double> prices) async {
    final result = await _predictRepo.predictStock(symbol, prices);
    return result;
  }
}