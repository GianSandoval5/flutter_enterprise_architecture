import 'package:equatable/equatable.dart';
import 'package:flutter_enterprise_architecture/features/auth/domain/entities/auth_user.dart';

enum AuthStatus {
  initial,
  checkingSession,
  unauthenticated,
  loading,
  authenticated,
  failure,
}

class AuthState extends Equatable {
  const AuthState({
    this.status = AuthStatus.initial,
    this.user,
    this.errorMessage,
  });

  final AuthStatus status;
  final AuthUser? user;
  final String? errorMessage;

  @override
  List<Object?> get props => [status, user, errorMessage];
}
