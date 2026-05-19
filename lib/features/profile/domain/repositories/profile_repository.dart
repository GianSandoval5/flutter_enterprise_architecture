import 'package:flutter_enterprise_architecture/features/profile/domain/entities/profile.dart';
import 'package:flutter_enterprise_architecture/shared/utils/result.dart';

abstract interface class ProfileRepository {
  Future<Result<Profile>> getProfile();
}
