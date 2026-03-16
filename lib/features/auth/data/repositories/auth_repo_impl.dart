import 'package:injectable/injectable.dart';
import '../../../../../config/error_handling/result.dart';
import '../../domain/entities/auth_entity.dart';
import '../../domain/repositories/auth_repo.dart';
import '../data_source/remote/auth_remote_data_source.dart';
import '../model/response/auth_response.dart';

@Injectable(as: AuthRepo)
class AuthRepoImpl implements AuthRepo {
  final AuthRemoteDataSource _authRemoteDataSource;
  AuthRepoImpl(this._authRemoteDataSource);
  @override
  Future<Result<AuthEntity>> login({
    required String email,
    required String password,
  }) async {
    final response = await _authRemoteDataSource.login(
      email: email,
      password: password,
    );
    switch (response) {
      case Success<AuthResponse>():
        {
          return Success(response.data.toEntity());
        }
      case Failure<AuthResponse>():
        {
          return Failure(response.errorMessage);
        }
    }
  }
}
