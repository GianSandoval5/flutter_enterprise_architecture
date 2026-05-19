import 'package:equatable/equatable.dart';

class Profile extends Equatable {
  const Profile({
    required this.id,
    required this.name,
    required this.email,
    required this.company,
  });

  final int id;
  final String name;
  final String email;
  final String company;

  @override
  List<Object> get props => [id, name, email, company];
}
