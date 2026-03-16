import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:stock_project/features/data/model/response/response_last_twenty_history.dart';
import '../../core/utils/end_point_const.dart';
import '../../features/auth/data/model/request/login_request.dart';
import '../../features/auth/data/model/response/auth_response.dart';
import '../../features/data/model/request/price_body_request.dart';
import '../../features/data/model/response/response_last_five_prices.dart';
import '../../features/data/model/response/response_predict_model.dart';
part 'api_client.g.dart';

@RestApi()
abstract class ApiClient {
  factory ApiClient(Dio dio, {String? baseUrl}) = _ApiClient;

  @POST('${EndPointConst.predict}/{symbol}')
  Future<ResponsePredictModel> predictStock(
    @Path("symbol") String symbol,
    @Body() PriceBodyRequest priceBodyRequest,
  );
  
  @GET('${EndPointConst.lastFive}/{symbol}')
  Future<ResponseLastFivePrices> getLastFiveAdjusted(
    @Path("symbol") String symbol,
  );

  @GET('${EndPointConst.lastTwentyHistory}/{symbol}')
  Future<ResponseLastTwentyHistory> getLastTwentyHistory(
    @Path("symbol") String symbol,
  );

  @POST(ApiEndPoint.login)
  Future<AuthResponse> login(@Body() LoginRequest login);
}
