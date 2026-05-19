import 'package:flutter_enterprise_architecture/core/storage/secure_storage_keys.dart';
import 'package:flutter_enterprise_architecture/core/storage/secure_storage_service.dart';

abstract interface class AuthTokenProvider {
  Future<String?> getAccessToken();
}

class SecureStorageAuthTokenProvider implements AuthTokenProvider {
  const SecureStorageAuthTokenProvider(this._storage);

  final SecureStorageService _storage;

  @override
  Future<String?> getAccessToken() {
    return _storage.read(SecureStorageKeys.accessToken);
  }
}
