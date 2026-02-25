import '../../../../core/usecases/usecase.dart';
import '../entities/auth_user.dart';
import '../repositories/auth_repository.dart';

class RegisterPatientUseCase
    implements UseCase<AuthUser, RegisterPatientParams> {
  RegisterPatientUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<AuthUser> call(RegisterPatientParams params) {
    return _repository.registerPatient(
      name: params.name,
      email: params.email,
      password: params.password,
    );
  }
}

class RegisterPatientParams {
  const RegisterPatientParams({
    required this.name,
    required this.email,
    required this.password,
  });

  final String name;
  final String email;
  final String password;
}
