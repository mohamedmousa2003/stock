import 'package:injectable/injectable.dart';
import '../../../../../../config/error_handling/execute_api.dart';
import '../../../../../../config/error_handling/result.dart';
import '../../../../../config/api/api_client.dart';
import '../../../data/data_source/remote/auth_remote_data_source.dart';
import '../../../data/model/request/login_request.dart';
import '../../../data/model/response/auth_response.dart';



@Injectable(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient _apiClient;

  AuthRemoteDataSourceImpl(this._apiClient);
  @override
  Future<Result<AuthResponse>> login({
    required String email,
    required String password,
  }) {
    return executeApi<AuthResponse>(() async {
      var response = await _apiClient.login(
        LoginRequest(email: email, password: password),
      );
      return response;
    });
  }
}
