import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/register_doctor_usecase.dart';
import '../../domain/usecases/register_patient_usecase.dart';
import '../../../../core/usecases/usecase.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required LoginUseCase loginUseCase,
    required RegisterPatientUseCase registerPatientUseCase,
    required RegisterDoctorUseCase registerDoctorUseCase,
    required LogoutUseCase logoutUseCase,
  }) : _loginUseCase = loginUseCase,
       _registerPatientUseCase = registerPatientUseCase,
       _registerDoctorUseCase = registerDoctorUseCase,
       _logoutUseCase = logoutUseCase,
       super(const AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<RegisterPatientRequested>(_onRegisterPatientRequested);
    on<RegisterDoctorRequested>(_onRegisterDoctorRequested);
    on<LogoutRequested>(_onLogoutRequested);
  }

  final LoginUseCase _loginUseCase;
  final RegisterPatientUseCase _registerPatientUseCase;
  final RegisterDoctorUseCase _registerDoctorUseCase;
  final LogoutUseCase _logoutUseCase;

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      final user = await _loginUseCase(
        LoginParams(email: event.email, password: event.password),
      );

      if (user.role == 'doctor' && !user.approved) {
        await _logoutUseCase(const NoParams());
        emit(const AuthError('Waiting for admin approval'));
        emit(const AuthUnauthenticated());
        return;
      }

      if (user.role != 'patient' && user.role != 'doctor' && user.role != 'admin') {
        await _logoutUseCase(const NoParams());
        emit(const AuthError('Invalid role assigned to user'));
        emit(const AuthUnauthenticated());
        return;
      }

      emit(AuthAuthenticated(user.role));
    } on FirebaseAuthException catch (e) {
      emit(AuthError(_mapAuthError(e)));
      emit(const AuthUnauthenticated());
    } catch (e) {
      emit(AuthError(e.toString()));
      emit(const AuthUnauthenticated());
    }
  }

  Future<void> _onRegisterPatientRequested(
    RegisterPatientRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      final user = await _registerPatientUseCase(
        RegisterPatientParams(
          name: event.name,
          email: event.email,
          password: event.password,
        ),
      );
      emit(AuthAuthenticated(user.role));
    } on FirebaseAuthException catch (e) {
      emit(AuthError(_mapAuthError(e)));
      emit(const AuthUnauthenticated());
    } catch (e) {
      emit(AuthError(e.toString()));
      emit(const AuthUnauthenticated());
    }
  }

  Future<void> _onRegisterDoctorRequested(
    RegisterDoctorRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      await _registerDoctorUseCase(
        RegisterDoctorParams(
          name: event.name,
          email: event.email,
          password: event.password,
          specialization: event.specialization,
        ),
      );
      emit(const AuthAuthenticated('doctor_pending'));
      emit(const AuthUnauthenticated());
    } on FirebaseAuthException catch (e) {
      emit(AuthError(_mapAuthError(e)));
      emit(const AuthUnauthenticated());
    } catch (e) {
      emit(AuthError('Something went wrong. Please try again.'));
      emit(const AuthUnauthenticated());
    }
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await _logoutUseCase(const NoParams());
    emit(const AuthUnauthenticated());
  }

  String _mapAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No user found with this email';
      case 'wrong-password':
        return 'Wrong password';
      case 'invalid-email':
        return 'Invalid email format';
      case 'invalid-credential':
        return 'Invalid email or password';
      case 'network-request-failed':
        return 'Network error. Check your connection';
      case 'email-already-in-use':
        return 'Email already registered';
      case 'weak-password':
        return 'Password is too weak';
      default:
        return e.message ?? 'Authentication error';
    }
  }
}
