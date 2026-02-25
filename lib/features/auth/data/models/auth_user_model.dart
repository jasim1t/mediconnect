import '../../domain/entities/auth_user.dart';

class AuthUserModel extends AuthUser {
  const AuthUserModel({
    required super.uid,
    required super.name,
    required super.email,
    required super.role,
    required super.approved,
    super.specialization,
  });

  factory AuthUserModel.fromFirestore({
    required String uid,
    required Map<String, dynamic> data,
  }) {
    return AuthUserModel(
      uid: uid,
      name: data['name']?.toString() ?? '',
      email: data['email']?.toString() ?? '',
      role: data['role']?.toString() ?? '',
      approved: data['approved'] == true,
      specialization: data['specialization']?.toString(),
    );
  }
}
