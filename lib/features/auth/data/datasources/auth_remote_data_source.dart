import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/constants/firestore_constants.dart';
import '../models/auth_user_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthUserModel> login({
    required String email,
    required String password,
  });

  Future<AuthUserModel> registerPatient({
    required String name,
    required String email,
    required String password,
  });

  Future<AuthUserModel> registerDoctor({
    required String name,
    required String email,
    required String password,
    required String specialization,
  });

  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl({
    required FirebaseAuth firebaseAuth,
    required FirebaseFirestore firestore,
  }) : _firebaseAuth = firebaseAuth,
       _firestore = firestore;

  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  @override
  Future<AuthUserModel> login({
    required String email,
    required String password,
  }) async {
    final credential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user;
    if (user == null) {
      throw FirebaseAuthException(
        code: 'user-not-found',
        message: 'No authenticated user found.',
      );
    }

    final docSnapshot = await _firestore
        .collection(FirestoreConstants.usersCollection)
        .doc(user.uid)
        .get();

    if (!docSnapshot.exists) {
      throw Exception('User record not found in database');
    }

    final data = docSnapshot.data();
    if (data == null) {
      throw Exception('User data is null');
    }

    return AuthUserModel.fromFirestore(uid: user.uid, data: data);
  }

  @override
  Future<AuthUserModel> registerPatient({
    required String name,
    required String email,
    required String password,
  }) async {
    final credential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user;
    if (user == null) {
      throw FirebaseAuthException(
        code: 'unknown',
        message: 'User account could not be created.',
      );
    }

    await _firestore
        .collection(FirestoreConstants.usersCollection)
        .doc(user.uid)
        .set(<String, dynamic>{
          'name': name,
          'email': email,
          'role': 'patient',
          'approved': true,
          'createdAt': FieldValue.serverTimestamp(),
        });

    return AuthUserModel(
      uid: user.uid,
      name: name,
      email: email,
      role: 'patient',
      approved: true,
    );
  }

  @override
  Future<AuthUserModel> registerDoctor({
    required String name,
    required String email,
    required String password,
    required String specialization,
  }) async {
    final credential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user;
    if (user == null) {
      throw FirebaseAuthException(
        code: 'unknown',
        message: 'User account could not be created.',
      );
    }

    await _firestore
        .collection(FirestoreConstants.usersCollection)
        .doc(user.uid)
        .set(<String, dynamic>{
          'name': name,
          'email': email,
          'specialization': specialization,
          'role': 'doctor',
          'approved': false,
          'isOnline': false,
          'createdAt': FieldValue.serverTimestamp(),
        });

    await _firebaseAuth.signOut();

    return AuthUserModel(
      uid: user.uid,
      name: name,
      email: email,
      role: 'doctor',
      approved: false,
      specialization: specialization,
    );
  }

  @override
  Future<void> logout() {
    return _firebaseAuth.signOut();
  }
}
