import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_enterprise_architecture/core/config/app_environment.dart';

class DioFactory {
  const DioFactory._();

  static Dio create(
    AppEnvironment environment, {
    Interceptor? authInterceptor,
  }) {
    final dio = Dio(
      BaseOptions(
        baseUrl: environment.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 20),
        sendTimeout: const Duration(seconds: 20),
        headers: const {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    if (authInterceptor != null) {
      dio.interceptors.add(authInterceptor);
    }

    if (environment.enableNetworkLogs && kDebugMode) {
      dio.interceptors.add(
        LogInterceptor(requestBody: true, responseBody: true),
      );
    }

    return dio;
  }
}
