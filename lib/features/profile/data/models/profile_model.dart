import 'package:flutter_enterprise_architecture/features/profile/domain/entities/profile.dart';

class ProfileModel {
  const ProfileModel({
    required this.id,
    required this.name,
    required this.email,
    required this.company,
  });

  final int id;
  final String name;
  final String email;
  final String company;

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    final companyJson = json['company'] as Map<String, dynamic>?;

    return ProfileModel(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      company: companyJson?['name'] as String? ?? 'Independent',
    );
  }

  Profile toEntity() {
    return Profile(id: id, name: name, email: email, company: company);
  }
}
