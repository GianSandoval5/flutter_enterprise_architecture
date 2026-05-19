import 'package:flutter_enterprise_architecture/core/errors/app_exception.dart';
import 'package:flutter_enterprise_architecture/features/auth/data/models/auth_user_model.dart';

abstract interface class AuthRemoteDataSource {
  Future<AuthUserModel> signIn({
    required String email,
    required String password,
  });
}

class FakeAuthRemoteDataSource implements AuthRemoteDataSource {
  @override
  Future<AuthUserModel> signIn({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 450));

    if (email != 'architect@example.com' || password != 'Enterprise123') {
      throw const UnauthorizedException('Invalid email or password');
    }

    return AuthUserModel.fromJson({
      'id': 'user_001',
      'email': email,
      'displayName': 'Mobile Architect',
      'token': 'sample.jwt.token',
    });
  }
}
