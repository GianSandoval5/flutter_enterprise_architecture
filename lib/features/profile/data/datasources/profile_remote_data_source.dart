import 'package:flutter_enterprise_architecture/core/network/api_client.dart';
import 'package:flutter_enterprise_architecture/features/profile/data/models/profile_model.dart';

abstract interface class ProfileRemoteDataSource {
  Future<ProfileModel> getProfile();
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  const ProfileRemoteDataSourceImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<ProfileModel> getProfile() async {
    final json = await _apiClient.get<Map<String, dynamic>>('/users/1');
    return ProfileModel.fromJson(json);
  }
}
