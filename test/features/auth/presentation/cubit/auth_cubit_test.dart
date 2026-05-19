import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_enterprise_architecture/core/errors/failure.dart';
import 'package:flutter_enterprise_architecture/features/auth/domain/entities/auth_user.dart';
import 'package:flutter_enterprise_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_enterprise_architecture/features/auth/domain/usecases/get_saved_user_use_case.dart';
import 'package:flutter_enterprise_architecture/features/auth/domain/usecases/sign_in_use_case.dart';
import 'package:flutter_enterprise_architecture/features/auth/domain/usecases/sign_out_use_case.dart';
import 'package:flutter_enterprise_architecture/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter_enterprise_architecture/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_enterprise_architecture/shared/utils/result.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const user = AuthUser(
    id: '1',
    email: 'architect@example.com',
    displayName: 'Mobile Architect',
    token: 'token',
  );

  AuthCubit buildCubit(AuthRepository repository) {
    return AuthCubit(
      getSavedUserUseCase: GetSavedUserUseCase(repository),
      signInUseCase: SignInUseCase(repository),
      signOutUseCase: SignOutUseCase(repository),
    );
  }

  blocTest<AuthCubit, AuthState>(
    'restores authenticated state when secure session exists',
    build: () => buildCubit(_AuthRepositoryFake(savedUser: user)),
    act: (cubit) => cubit.restoreSession(),
    expect: () => [
      const AuthState(status: AuthStatus.checkingSession),
      const AuthState(status: AuthStatus.authenticated, user: user),
    ],
  );

  blocTest<AuthCubit, AuthState>(
    'emits authenticated after valid sign in',
    build: () => buildCubit(_AuthRepositoryFake(signInUser: user)),
    act: (cubit) => cubit.signIn(
      email: 'architect@example.com',
      password: 'Enterprise123',
    ),
    expect: () => [
      const AuthState(status: AuthStatus.loading),
      const AuthState(status: AuthStatus.authenticated, user: user),
    ],
  );

  blocTest<AuthCubit, AuthState>(
    'clears session on sign out',
    seed: () => const AuthState(status: AuthStatus.authenticated, user: user),
    build: () => buildCubit(_AuthRepositoryFake()),
    act: (cubit) => cubit.signOut(),
    expect: () => [
      const AuthState(status: AuthStatus.loading, user: user),
      const AuthState(status: AuthStatus.unauthenticated),
    ],
  );
}

class _AuthRepositoryFake implements AuthRepository {
  const _AuthRepositoryFake({
    this.savedUser,
    this.signInUser,
  });

  final AuthUser? savedUser;
  final AuthUser? signInUser;

  @override
  Future<Result<AuthUser?>> getSavedUser() async {
    return Success(savedUser);
  }

  @override
  Future<Result<AuthUser>> signIn({
    required String email,
    required String password,
  }) async {
    if (signInUser == null) {
      return const Error(AuthFailure('Invalid credentials'));
    }

    return Success(signInUser!);
  }

  @override
  Future<Result<void>> signOut() async {
    return const Success<void>(null);
  }
}
