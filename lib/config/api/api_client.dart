import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:stock_project/features/data/model/response/response_last_twenty_history.dart';

import '../../core/utils/end_point_const.dart';
import '../../features/auth/data/model/request/login_request.dart';
import '../../features/auth/data/model/request/register_request.dart';
import '../../features/auth/data/model/response/auth_response.dart';
import '../../features/data/model/request/price_body_request.dart';
import '../../features/data/model/response/day/stock_model.dart';
import '../../features/data/model/response/response_last_five_prices.dart';
import '../../features/data/model/response/response_predict_model.dart';
import '../../features/news/data/model/response/response_news.dart';
import '../../features/profile/data/models/request/change_password/change_password_request.dart';
import '../../features/profile/data/models/responses/change_password/change_password_response.dart';
import '../../features/profile/data/models/responses/update_user_response/update_profile_response.dart';
import '../../features/profile/data/models/update_profile_request.dart';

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
}

@RestApi(baseUrl: ApiEndPoints.baseUrl)
abstract class AuthApiClient {
  factory AuthApiClient(Dio dio, {String? baseUrl}) = _AuthApiClient;

  @POST(ApiEndPoints.login)
  Future<AuthResponse> login(@Body() LoginRequest login);

  @POST(ApiEndPoints.register)
  Future<AuthResponse> register(@Body() RegisterRequest request);

  @PUT(ApiEndPoints.editProfile)
  Future<UpdateProfileResponse> updateUserData(
    @Body() UpdateProfileRequest request,
  );

  @PATCH(ApiEndPoints.changePassword)
  Future<ChangePasswordResponse> changePassword(
    @Body() ChangePasswordRequest changePasswordRequest,
  );

  @GET(ApiEndPointsTime.times)
  Future<StockModel> predictStock(
    @Query("function") String function,
    @Query("symbol") String symbol,
    @Query("apikey") String apikey,
  );

  @GET(ApiEndPointsTime.times)
  Future<ResponseNews> newsStock(
    @Query("function") String function,
    @Query("symbol") String symbol,
    @Query("apikey") String apikey,
  );
}
