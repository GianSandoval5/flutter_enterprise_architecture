import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_enterprise_architecture/features/auth/domain/usecases/get_saved_user_use_case.dart';
import 'package:flutter_enterprise_architecture/features/auth/domain/usecases/sign_in_use_case.dart';
import 'package:flutter_enterprise_architecture/features/auth/domain/usecases/sign_out_use_case.dart';
import 'package:flutter_enterprise_architecture/features/auth/presentation/cubit/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({
    required GetSavedUserUseCase getSavedUserUseCase,
    required SignInUseCase signInUseCase,
    required SignOutUseCase signOutUseCase,
  }) : _getSavedUserUseCase = getSavedUserUseCase,
       _signInUseCase = signInUseCase,
       _signOutUseCase = signOutUseCase,
       super(const AuthState());

  final GetSavedUserUseCase _getSavedUserUseCase;
  final SignInUseCase _signInUseCase;
  final SignOutUseCase _signOutUseCase;

  Future<void> restoreSession() async {
    emit(const AuthState(status: AuthStatus.checkingSession));

    final result = await _getSavedUserUseCase();

    result.fold(
      onSuccess: (user) {
        if (user == null) {
          emit(const AuthState(status: AuthStatus.unauthenticated));
          return;
        }

        emit(AuthState(status: AuthStatus.authenticated, user: user));
      },
      onFailure: (failure) => emit(
        AuthState(
          status: AuthStatus.unauthenticated,
          errorMessage: failure.message,
        ),
      ),
    );
  }

  Future<void> signIn({required String email, required String password}) async {
    emit(AuthState(status: AuthStatus.loading, user: state.user));

    final result = await _signInUseCase(email: email, password: password);

    result.fold(
      onSuccess: (user) =>
          emit(AuthState(status: AuthStatus.authenticated, user: user)),
      onFailure: (failure) => emit(
        AuthState(
          status: AuthStatus.failure,
          user: state.user,
          errorMessage: failure.message,
        ),
      ),
    );
  }

  Future<void> signOut() async {
    emit(AuthState(status: AuthStatus.loading, user: state.user));

    final result = await _signOutUseCase();

    result.fold(
      onSuccess: (_) =>
          emit(const AuthState(status: AuthStatus.unauthenticated)),
      onFailure: (failure) => emit(
        AuthState(
          status: AuthStatus.failure,
          user: state.user,
          errorMessage: failure.message,
        ),
      ),
    );
  }
}
