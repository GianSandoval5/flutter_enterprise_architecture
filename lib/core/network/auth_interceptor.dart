import 'package:dio/dio.dart';
import 'package:flutter_enterprise_architecture/core/network/auth_token_provider.dart';

class AuthInterceptor extends Interceptor {
  const AuthInterceptor(this._tokenProvider);

  final AuthTokenProvider _tokenProvider;

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _tokenProvider.getAccessToken();

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }
}
