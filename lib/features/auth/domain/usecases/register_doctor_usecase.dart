import '../../../../core/usecases/usecase.dart';
import '../entities/auth_user.dart';
import '../repositories/auth_repository.dart';

class RegisterDoctorUseCase implements UseCase<AuthUser, RegisterDoctorParams> {
  RegisterDoctorUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<AuthUser> call(RegisterDoctorParams params) {
    return _repository.registerDoctor(
      name: params.name,
      email: params.email,
      password: params.password,
      specialization: params.specialization,
    );
  }
}

class RegisterDoctorParams {
  const RegisterDoctorParams({
    required this.name,
    required this.email,
    required this.password,
    required this.specialization,
  });

  final String name;
  final String email;
  final String password;
  final String specialization;
}
