import 'package:injectable/injectable.dart';
import 'package:stock_project/config/api/api_client.dart';
import 'package:stock_project/config/error_handling/result.dart';
import 'package:stock_project/features/news/data/data_source/data_source_new.dart';
import 'package:stock_project/features/news/data/model/response/response_news.dart';

import '../../../../config/error_handling/execute_api.dart';

@Injectable(as: DataSourceNew)
class DataSourceNewImpl implements DataSourceNew {
  final AuthApiClient _apiClient;

  DataSourceNewImpl(this._apiClient);

  @override
  Future<Result<ResponseNews>> getNews(
    String symbol,
    String apikey,
    String function,
  ) {
    return executeApi<ResponseNews>(() async {
      var response = await _apiClient.newsStock(function, symbol, apikey);
      return response;
    });
  }
}
