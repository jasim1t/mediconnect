import '../entities/auth_user.dart';

abstract class AuthRepository {
  Future<AuthUser> login({
    required String email,
    required String password,
  });

  Future<AuthUser> registerPatient({
    required String name,
    required String email,
    required String password,
  });

  Future<AuthUser> registerDoctor({
    required String name,
    required String email,
    required String password,
    required String specialization,
  });

  Future<void> logout();
}
