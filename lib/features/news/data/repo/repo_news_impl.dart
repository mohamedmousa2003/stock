import 'package:injectable/injectable.dart';
import 'package:stock_project/config/error_handling/result.dart';
import 'package:stock_project/features/news/data/model/response/response_news.dart';

import '../../domain/repo/repo_new.dart';
import '../data_source/data_source_new.dart';

@Injectable(as: RepoNews)
class RepoNewsImpl implements RepoNews {
  final DataSourceNew _dataSourceNew;

  RepoNewsImpl(this._dataSourceNew);

  @override
  Future<Result<ResponseNews>> getNews(
    String symbol,
    String apikey,
    String function,
  ) async {
    final response = await _dataSourceNew.getNews(symbol, apikey, function);
    switch (response) {
      case Success<ResponseNews>():
        {
          return Success(response.data);
        }
      case Failure<ResponseNews>():
        {
          return Failure(response.errorMessage);
        }
    }
  }
}
