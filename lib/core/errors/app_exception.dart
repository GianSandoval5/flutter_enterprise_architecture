import 'package:equatable/equatable.dart';

sealed class AppException extends Equatable implements Exception {
  const AppException(this.message, {this.code});

  final String message;
  final String? code;

  @override
  List<Object?> get props => [message, code];
}

class NetworkException extends AppException {
  const NetworkException(super.message, {super.code});
}

class UnauthorizedException extends AppException {
  const UnauthorizedException([super.message = 'Unauthorized', String? code])
    : super(code: code);
}

class ValidationException extends AppException {
  const ValidationException(super.message, {super.code});
}

class UnknownException extends AppException {
  const UnknownException([super.message = 'Unexpected error', String? code])
    : super(code: code);
}
