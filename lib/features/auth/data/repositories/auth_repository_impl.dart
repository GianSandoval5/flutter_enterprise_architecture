import 'package:flutter_enterprise_architecture/core/errors/app_exception.dart';
import 'package:flutter_enterprise_architecture/core/errors/failure.dart';
import 'package:flutter_enterprise_architecture/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutter_enterprise_architecture/features/auth/domain/entities/auth_user.dart';
import 'package:flutter_enterprise_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_enterprise_architecture/shared/utils/result.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._remoteDataSource);

  final AuthRemoteDataSource _remoteDataSource;

  @override
  Future<Result<AuthUser>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final user = await _remoteDataSource.signIn(
        email: email,
        password: password,
      );
      return Success(user.toEntity());
    } on UnauthorizedException catch (error) {
      return Error(AuthFailure(error.message, code: error.code));
    } on AppException catch (error) {
      return Error(NetworkFailure(error.message, code: error.code));
    } catch (_) {
      return const Error(UnknownFailure('Unable to sign in'));
    }
  }
}
