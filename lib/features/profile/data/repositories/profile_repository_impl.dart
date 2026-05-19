import 'package:flutter_enterprise_architecture/core/errors/app_exception.dart';
import 'package:flutter_enterprise_architecture/core/errors/failure.dart';
import 'package:flutter_enterprise_architecture/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:flutter_enterprise_architecture/features/profile/domain/entities/profile.dart';
import 'package:flutter_enterprise_architecture/features/profile/domain/repositories/profile_repository.dart';
import 'package:flutter_enterprise_architecture/shared/utils/result.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl(this._remoteDataSource);

  final ProfileRemoteDataSource _remoteDataSource;

  @override
  Future<Result<Profile>> getProfile() async {
    try {
      final profile = await _remoteDataSource.getProfile();
      return Success(profile.toEntity());
    } on AppException catch (error) {
      return Error(NetworkFailure(error.message, code: error.code));
    } catch (_) {
      return const Error(UnknownFailure('Unable to load profile'));
    }
  }
}
