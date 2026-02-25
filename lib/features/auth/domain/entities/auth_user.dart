import 'package:equatable/equatable.dart';

class AuthUser extends Equatable {
  const AuthUser({
    required this.uid,
    required this.name,
    required this.email,
    required this.role,
    required this.approved,
    this.specialization,
  });

  final String uid;
  final String name;
  final String email;
  final String role;
  final bool approved;
  final String? specialization;

  @override
  List<Object?> get props => <Object?>[
    uid,
    name,
    email,
    role,
    approved,
    specialization,
  ];
}
