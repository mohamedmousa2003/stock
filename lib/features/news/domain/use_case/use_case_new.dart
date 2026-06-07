import 'package:injectable/injectable.dart';
import 'package:stock_project/features/news/domain/repo/repo_new.dart';

import '../../../../config/error_handling/result.dart';
import '../../data/model/response/response_news.dart';

@injectable
class UseCaseNew {
  final RepoNews repoNew;

  UseCaseNew(this.repoNew);

  Future<Result<ResponseNews>> getNews(
    String symbol,
    String apikey,
    String function,
  ) {
    return repoNew.getNews(symbol, apikey, function);
  }
}
