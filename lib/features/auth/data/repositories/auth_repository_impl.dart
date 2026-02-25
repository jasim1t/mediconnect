import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remoteDataSource);

  final AuthRemoteDataSource _remoteDataSource;

  @override
  Future<AuthUser> login({
    required String email,
    required String password,
  }) {
    return _remoteDataSource.login(email: email, password: password);
  }

  @override
  Future<AuthUser> registerPatient({
    required String name,
    required String email,
    required String password,
  }) {
    return _remoteDataSource.registerPatient(
      name: name,
      email: email,
      password: password,
    );
  }

  @override
  Future<AuthUser> registerDoctor({
    required String name,
    required String email,
    required String password,
    required String specialization,
  }) {
    return _remoteDataSource.registerDoctor(
      name: name,
      email: email,
      password: password,
      specialization: specialization,
    );
  }

  @override
  Future<void> logout() {
    return _remoteDataSource.logout();
  }
}
