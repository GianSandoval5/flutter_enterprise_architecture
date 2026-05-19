import 'package:flutter_enterprise_architecture/features/profile/domain/entities/profile.dart';
import 'package:flutter_enterprise_architecture/features/profile/domain/repositories/profile_repository.dart';
import 'package:flutter_enterprise_architecture/shared/utils/result.dart';

class GetProfileUseCase {
  const GetProfileUseCase(this._repository);

  final ProfileRepository _repository;

  Future<Result<Profile>> call() {
    return _repository.getProfile();
  }
}
