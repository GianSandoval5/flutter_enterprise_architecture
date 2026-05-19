import 'package:flutter_enterprise_architecture/core/errors/app_exception.dart';
import 'package:flutter_enterprise_architecture/core/errors/failure.dart';

class AuthFailureMapper {
  const AuthFailureMapper._();

  static Failure fromException(Object error) {
    if (error is UnauthorizedException) {
      return AuthFailure(error.message, code: error.code);
    }

    if (error is ValidationException) {
      return ValidationFailure(error.message, code: error.code);
    }

    if (error is NetworkException) {
      return NetworkFailure(error.message, code: error.code);
    }

    if (error is AppException) {
      return UnknownFailure(error.message, code: error.code);
    }

    return const UnknownFailure('Unable to complete authentication request');
  }
}
