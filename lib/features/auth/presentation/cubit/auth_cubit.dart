import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_enterprise_architecture/features/auth/domain/usecases/sign_in_use_case.dart';
import 'package:flutter_enterprise_architecture/features/auth/presentation/cubit/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._signInUseCase) : super(const AuthState());

  final SignInUseCase _signInUseCase;

  Future<void> signIn({required String email, required String password}) async {
    emit(state.copyWith(status: AuthStatus.loading));

    final result = await _signInUseCase(email: email, password: password);

    result.fold(
      onSuccess: (user) => emit(
        state.copyWith(status: AuthStatus.authenticated, user: user),
      ),
      onFailure: (failure) => emit(
        state.copyWith(
          status: AuthStatus.failure,
          errorMessage: failure.message,
        ),
      ),
    );
  }
}
