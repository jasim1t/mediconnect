import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'data/datasources/booking_remote_data_source.dart';
import 'data/repositories/booking_repository_impl.dart';
import 'domain/usecases/book_slot_usecase.dart';
import 'domain/usecases/get_approved_doctors_usecase.dart';
import 'domain/usecases/get_available_slots_usecase.dart';
import 'presentation/bloc/booking_bloc.dart';

BookingBloc createBookingBloc() {
  final BookingRemoteDataSource remoteDataSource = BookingRemoteDataSourceImpl(
    firestore: FirebaseFirestore.instance,
    firebaseAuth: FirebaseAuth.instance,
  );
  final BookingRepositoryImpl repository = BookingRepositoryImpl(
    remoteDataSource,
  );

  return BookingBloc(
    getApprovedDoctorsUseCase: GetApprovedDoctorsUseCase(repository),
    getAvailableSlotsUseCase: GetAvailableSlotsUseCase(repository),
    bookSlotUseCase: BookSlotUseCase(repository),
  );
}
