import '../../../../../config/error_handling/result.dart';
import '../entities/auth_entity.dart';

abstract interface class AuthRepo {

 Future<Result<AuthEntity>> login({required String email,required String password});


 }