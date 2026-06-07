import 'package:injectable/injectable.dart';

import '../../../../config/error_handling/result.dart';
import '../../../auth/domain/entities/user_entity.dart';
import '../../data/models/update_profile_request.dart';
import '../repositories/profile_repo.dart';

@injectable
class ProfileUseCase {
  ProfileRepo profileRepo;

  ProfileUseCase(this.profileRepo);

  Future<Result<UserEntity>> call({
    required UpdateProfileRequest request,
  }) async {
    return await profileRepo.updateUserData(request);
  }
}
