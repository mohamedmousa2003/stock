import '../../../../../config/error_handling/result.dart';
import '../../models/responses/change_password/change_password_response.dart';
import '../../models/responses/update_user_response/updated_user_data.dart';
import '../../models/update_profile_request.dart';

abstract interface class ProfileRemoteDataSource {
  Future<Result<UpdatedUserData>> updateUserData(UpdateProfileRequest request);

  Future<Result<ChangePasswordResponse>> changePassword({
    required String oldPassword,
    required String newPassword,
    required String rePassword,
  });
}
