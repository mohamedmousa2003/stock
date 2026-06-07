import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:stock_project/config/error_handling/result.dart';
import 'package:stock_project/features/news/data/model/response/response_news.dart';

import '../../domain/use_case/use_case_new.dart';
import 'news_detail_state.dart';

@injectable
class NewsCubit extends Cubit<NewsState> {
  NewsCubit(this._newsUseCase) : super(NewsInitial());
  final UseCaseNew _newsUseCase;

  Future<void> getTimeSeriesDaily(
    String symbol,
    String apikey,
    String function,
  ) async {
    emit(NewsLoading());
    final result = await _newsUseCase.getNews(symbol, apikey, function);
    switch (result) {
      case Success<ResponseNews>():
        emit(NewsLoaded(result.data.feed ?? []));
      case Failure<ResponseNews>():
        emit(NewsError(result.errorMessage));
    }
  }
}
