import '../../../../config/error_handling/result.dart';
import '../model/response/response_news.dart';

abstract class DataSourceNew {
  Future<Result<ResponseNews>> getNews(
    String symbol,
    String apikey,
    String function,
  );
}
