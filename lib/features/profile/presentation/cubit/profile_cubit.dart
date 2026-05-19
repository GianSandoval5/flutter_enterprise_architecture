import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_enterprise_architecture/features/profile/domain/usecases/get_profile_use_case.dart';
import 'package:flutter_enterprise_architecture/features/profile/presentation/cubit/profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._getProfileUseCase) : super(const ProfileState());

  final GetProfileUseCase _getProfileUseCase;

  Future<void> loadProfile() async {
    emit(state.copyWith(status: ProfileStatus.loading));

    final result = await _getProfileUseCase();

    result.fold(
      onSuccess: (profile) => emit(
        state.copyWith(status: ProfileStatus.loaded, profile: profile),
      ),
      onFailure: (failure) => emit(
        state.copyWith(
          status: ProfileStatus.failure,
          errorMessage: failure.message,
        ),
      ),
    );
  }
}
