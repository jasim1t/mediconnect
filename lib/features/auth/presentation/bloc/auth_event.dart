import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => <Object?>[];
}

class LoginRequested extends AuthEvent {
  const LoginRequested({
    required this.email,
    required this.password,
  });

  final String email;
  final String password;

  @override
  List<Object?> get props => <Object?>[email, password];
}

class RegisterPatientRequested extends AuthEvent {
  const RegisterPatientRequested({
    required this.name,
    required this.email,
    required this.password,
  });

  final String name;
  final String email;
  final String password;

  @override
  List<Object?> get props => <Object?>[name, email, password];
}

class RegisterDoctorRequested extends AuthEvent {
  const RegisterDoctorRequested({
    required this.name,
    required this.email,
    required this.password,
    required this.specialization,
  });

  final String name;
  final String email;
  final String password;
  final String specialization;

  @override
  List<Object?> get props => <Object?>[name, email, password, specialization];
}

class LogoutRequested extends AuthEvent {
  const LogoutRequested();
}
