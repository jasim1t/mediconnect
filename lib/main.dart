import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';

import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/domain/usecases/logout_usecase.dart';
import 'features/auth/domain/usecases/register_doctor_usecase.dart';
import 'features/auth/domain/usecases/register_patient_usecase.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'firebase_options.dart';
import 'screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final AuthRemoteDataSource remoteDataSource = AuthRemoteDataSourceImpl(
    firebaseAuth: FirebaseAuth.instance,
    firestore: FirebaseFirestore.instance,
  );
  final AuthRepositoryImpl authRepository = AuthRepositoryImpl(remoteDataSource);
  final AuthBloc authBloc = AuthBloc(
    loginUseCase: LoginUseCase(authRepository),
    registerPatientUseCase: RegisterPatientUseCase(authRepository),
    registerDoctorUseCase: RegisterDoctorUseCase(authRepository),
    logoutUseCase: LogoutUseCase(authRepository),
  );

  runApp(
    BlocProvider<AuthBloc>(
      create: (_) => authBloc,
      child: const MediconnectApp(),
    ),
  );
}

class MediconnectApp extends StatelessWidget {
  const MediconnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mediconnect',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0BDADA),
          primary: const Color(0xFF0BDADA),
        ),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}
