import 'package:stock_project/config/error_handling/result.dart';
import 'package:stock_project/features/news/data/model/response/response_news.dart';

abstract class RepoNews {
  Future<Result<ResponseNews>> getNews(
    String symbol,
    String apikey,
    String function,
  );
}
