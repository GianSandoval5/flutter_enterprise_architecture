import 'package:flutter_enterprise_architecture/core/storage/secure_storage_keys.dart';
import 'package:flutter_enterprise_architecture/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:flutter_enterprise_architecture/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutter_enterprise_architecture/features/auth/data/models/auth_user_model.dart';
import 'package:flutter_enterprise_architecture/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_enterprise_architecture/features/auth/domain/entities/auth_user.dart';
import 'package:flutter_enterprise_architecture/shared/utils/result.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../fakes/in_memory_secure_storage_service.dart';

void main() {
  const userModel = AuthUserModel(
    id: '1',
    email: 'architect@example.com',
    displayName: 'Mobile Architect',
    token: 'token',
  );

  test('signIn persists access token and cached user', () async {
    final storage = InMemorySecureStorageService();
    final repository = AuthRepositoryImpl(
      remoteDataSource: _RemoteDataSourceFake(userModel),
      localDataSource: SecureAuthLocalDataSource(storage),
    );

    final result = await repository.signIn(
      email: 'architect@example.com',
      password: 'Enterprise123',
    );

    expect(result, isA<Success<AuthUser>>());
    expect(await storage.read(SecureStorageKeys.accessToken), 'token');
    expect(await storage.read(SecureStorageKeys.userSession), isNotNull);
  });

  test('signOut clears persisted session', () async {
    final storage = InMemorySecureStorageService();
    final localDataSource = SecureAuthLocalDataSource(storage);
    final repository = AuthRepositoryImpl(
      remoteDataSource: _RemoteDataSourceFake(userModel),
      localDataSource: localDataSource,
    );

    await localDataSource.cacheUser(userModel);
    await repository.signOut();

    expect(await storage.read(SecureStorageKeys.accessToken), isNull);
    expect(await storage.read(SecureStorageKeys.userSession), isNull);
  });
}

class _RemoteDataSourceFake implements AuthRemoteDataSource {
  const _RemoteDataSourceFake(this.user);

  final AuthUserModel user;

  @override
  Future<AuthUserModel> signIn({
    required String email,
    required String password,
  }) async {
    return user;
  }
}
