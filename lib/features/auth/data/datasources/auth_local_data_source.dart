import 'dart:convert';

import 'package:flutter_enterprise_architecture/core/storage/secure_storage_keys.dart';
import 'package:flutter_enterprise_architecture/core/storage/secure_storage_service.dart';
import 'package:flutter_enterprise_architecture/features/auth/data/models/auth_user_model.dart';

abstract interface class AuthLocalDataSource {
  Future<AuthUserModel?> getCachedUser();

  Future<void> cacheUser(AuthUserModel user);

  Future<void> clearSession();
}

class SecureAuthLocalDataSource implements AuthLocalDataSource {
  const SecureAuthLocalDataSource(this._storage);

  final SecureStorageService _storage;

  @override
  Future<AuthUserModel?> getCachedUser() async {
    final rawUser = await _storage.read(SecureStorageKeys.userSession);

    if (rawUser == null || rawUser.isEmpty) {
      return null;
    }

    final decoded = jsonDecode(rawUser) as Map<String, dynamic>;
    return AuthUserModel.fromJson(decoded);
  }

  @override
  Future<void> cacheUser(AuthUserModel user) async {
    await _storage.write(
      key: SecureStorageKeys.accessToken,
      value: user.token,
    );
    await _storage.write(
      key: SecureStorageKeys.userSession,
      value: jsonEncode(user.toJson()),
    );
  }

  @override
  Future<void> clearSession() async {
    await _storage.delete(SecureStorageKeys.accessToken);
    await _storage.delete(SecureStorageKeys.userSession);
  }
}
