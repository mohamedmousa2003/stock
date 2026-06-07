import '../../../../config/error_handling/result.dart';
import '../../../auth/domain/entities/user_entity.dart';
import '../../data/models/update_profile_request.dart';
import '../entities/change_password_entity.dart';

abstract interface class ProfileRepo {
  Future<Result<UserEntity>> updateUserData(UpdateProfileRequest request);

  ///? Change password
  Future<Result<ChangePasswordEntity>> changePassword({
    required String oldPassword,
    required String newPassword,
    required String rePassword,
  });
}
