import 'package:flutter_enterprise_architecture/core/errors/failure.dart';
import 'package:flutter_enterprise_architecture/features/auth/domain/entities/auth_user.dart';
import 'package:flutter_enterprise_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_enterprise_architecture/shared/utils/result.dart';

class SignInUseCase {
  const SignInUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<AuthUser>> call({
    required String email,
    required String password,
  }) {
    if (email.trim().isEmpty || !email.contains('@')) {
      return Future.value(
        const Error(ValidationFailure('Enter a valid email address')),
      );
    }

    if (password.length < 8) {
      return Future.value(
        const Error(ValidationFailure('Password must be at least 8 characters')),
      );
    }

    return _repository.signIn(email: email.trim(), password: password);
  }
}
