import 'package:flutter_enterprise_architecture/core/errors/app_exception.dart';
import 'package:flutter_enterprise_architecture/core/errors/failure.dart';
import 'package:flutter_enterprise_architecture/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:flutter_enterprise_architecture/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutter_enterprise_architecture/features/auth/data/mappers/auth_failure_mapper.dart';
import 'package:flutter_enterprise_architecture/features/auth/domain/entities/auth_user.dart';
import 'package:flutter_enterprise_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_enterprise_architecture/shared/utils/result.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    required AuthLocalDataSource localDataSource,
  }) : _remoteDataSource = remoteDataSource,
       _localDataSource = localDataSource;

  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;

  @override
  Future<Result<AuthUser?>> getSavedUser() async {
    try {
      final cachedUser = await _localDataSource.getCachedUser();
      return Success(cachedUser?.toEntity());
    } catch (_) {
      await _localDataSource.clearSession();
      return const Error(AuthFailure('Saved session is no longer valid'));
    }
  }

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
      await _localDataSource.cacheUser(user);
      return Success(user.toEntity());
    } on UnauthorizedException catch (error) {
      return Error(AuthFailure(error.message, code: error.code));
    } on AppException catch (error) {
      return Error(NetworkFailure(error.message, code: error.code));
    } catch (error) {
      return Error(AuthFailureMapper.fromException(error));
    }
  }

  @override
  Future<Result<void>> signOut() async {
    try {
      await _localDataSource.clearSession();
      return const Success<void>(null);
    } catch (_) {
      return const Error(UnknownFailure('Unable to clear session'));
    }
  }
}
