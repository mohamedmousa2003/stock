import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

import '../../../../core/utils/end_point_const.dart';
import '../../data/models/request/change_password/change_password_request.dart';
import '../../data/models/responses/change_password/change_password_response.dart';
import '../../data/models/responses/update_user_response/update_profile_response.dart';
import '../../data/models/update_profile_request.dart';

part 'profile_api_client.g.dart';

@injectable
@RestApi()
abstract class ProfileApiClient {
  @factoryMethod
  factory ProfileApiClient(Dio dio) = _ProfileApiClient;

  @PUT(ApiEndPoints.editProfile)
  Future<UpdateProfileResponse> updateUserData(
    @Body() UpdateProfileRequest request,
  );

  @PATCH(ApiEndPoints.changePassword)
  Future<ChangePasswordResponse> changePassword(
    @Body() ChangePasswordRequest changePasswordRequest,
  );
}
