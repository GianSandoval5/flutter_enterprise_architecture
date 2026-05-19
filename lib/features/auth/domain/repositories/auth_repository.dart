import 'package:flutter_enterprise_architecture/features/auth/domain/entities/auth_user.dart';
import 'package:flutter_enterprise_architecture/shared/utils/result.dart';

abstract interface class AuthRepository {
  Future<Result<AuthUser?>> getSavedUser();

  Future<Result<AuthUser>> signIn({
    required String email,
    required String password,
  });

  Future<Result<void>> signOut();
}
