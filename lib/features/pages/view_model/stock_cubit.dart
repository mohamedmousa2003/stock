import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:stock_project/config/error_handling/result.dart';

import '../../data/model/response/response_last_five_prices.dart';
import '../../data/model/response/response_predict_model.dart';
import '../../domain/use_case/use_case_last_five_adjusted.dart';
import '../../domain/use_case/use_case_predict.dart';

part 'stock_state.dart';

@injectable
class StockCubit extends Cubit<StockState> {
  StockCubit(this._caseLastFiveAdjusted) : super(StockInitial());
  final UseCaseLastFiveAdjusted _caseLastFiveAdjusted;

  Future<void>getLastFiveAdjusted(String symbol)async {
    emit(StockLoading());
    final response = await _caseLastFiveAdjusted.call(symbol);
    switch(response){

      case Success<ResponseLastFivePrices>():
        {emit(StockSuccess(response.data));
        }
      case Failure<ResponseLastFivePrices>():
       {
         emit(StockError(response.errorMessage));
       }
    }
  }


}


@injectable
class PredictCubit extends Cubit<PredictState>{
  PredictCubit(this._casePredict) : super(PredictStateInitial());
  final UseCasePredict _casePredict;

  Future<void>predictStock(String symbol,List<double> prices)async {
    emit(PredictStateLoading());
    final response = await _casePredict.call(symbol, prices);
    switch(response) {
      case Success<ResponsePredictModel>():
        {
          emit(PredictStateSuccess(response.data));
        }
      case Failure<ResponsePredictModel>():
        {
          emit(PredictStateError(response.errorMessage));
        }
    }
  }
}
