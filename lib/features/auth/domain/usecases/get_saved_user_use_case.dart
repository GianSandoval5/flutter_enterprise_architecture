import 'package:flutter_enterprise_architecture/features/auth/domain/entities/auth_user.dart';
import 'package:flutter_enterprise_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_enterprise_architecture/shared/utils/result.dart';

class GetSavedUserUseCase {
  const GetSavedUserUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<AuthUser?>> call() {
    return _repository.getSavedUser();
  }
}
