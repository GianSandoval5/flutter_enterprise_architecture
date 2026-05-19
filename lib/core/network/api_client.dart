import 'package:dio/dio.dart';
import 'package:flutter_enterprise_architecture/core/errors/app_exception.dart';

class ApiClient {
  const ApiClient(this._dio);

  final Dio _dio;

  Future<T> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get<T>(
        path,
        queryParameters: queryParameters,
      );
      return response.data as T;
    } on DioException catch (error) {
      throw _mapDioException(error);
    }
  }

  Future<T> post<T>(String path, {Object? body}) async {
    try {
      final response = await _dio.post<T>(path, data: body);
      return response.data as T;
    } on DioException catch (error) {
      throw _mapDioException(error);
    }
  }

  AppException _mapDioException(DioException error) {
    final statusCode = error.response?.statusCode;

    if (statusCode == 401 || statusCode == 403) {
      return const UnauthorizedException();
    }

    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout ||
        error.type == DioExceptionType.connectionError) {
      return const NetworkException('Network connection failed');
    }

    return NetworkException(
      error.response?.statusMessage ?? 'Request failed',
      code: statusCode?.toString(),
    );
  }
}
