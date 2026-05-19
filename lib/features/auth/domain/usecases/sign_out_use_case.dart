import 'package:flutter_enterprise_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_enterprise_architecture/shared/utils/result.dart';

class SignOutUseCase {
  const SignOutUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<void>> call() {
    return _repository.signOut();
  }
}
