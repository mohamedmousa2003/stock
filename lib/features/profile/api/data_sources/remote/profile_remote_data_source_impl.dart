import 'package:injectable/injectable.dart';

import '../../../../../config/api/api_client.dart';
import '../../../../../config/error_handling/execute_api.dart';
import '../../../../../config/error_handling/result.dart';
import '../../../data/data_sources/remote/profile_remote_data_source.dart';
import '../../../data/models/request/change_password/change_password_request.dart';
import '../../../data/models/responses/change_password/change_password_response.dart';
import '../../../data/models/responses/update_user_response/updated_user_data.dart';
import '../../../data/models/update_profile_request.dart';

@Injectable(as: ProfileRemoteDataSource)
class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final AuthApiClient _apiClient;

  ProfileRemoteDataSourceImpl(this._apiClient);

  @override
  Future<Result<UpdatedUserData>> updateUserData(UpdateProfileRequest request) {
    return executeApi(() async {
      final response = await _apiClient.updateUserData(request);
      if (response.user == null) {
        throw Exception("No Results Yet");
      }

      return response.user!;
    });
  }

  @override
  Future<Result<ChangePasswordResponse>> changePassword({
    required String oldPassword,
    required String newPassword,
    required String rePassword,
  }) {
    return executeApi(() async {
      final response = await _apiClient.changePassword(
        ChangePasswordRequest(
          oldPassword: oldPassword,
          password: newPassword,
          rePassword: rePassword,
        ),
      );
      return response;
    });
  }
}
