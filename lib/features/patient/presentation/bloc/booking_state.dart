import 'package:equatable/equatable.dart';

import '../../domain/entities/doctor_entity.dart';
import '../../domain/entities/patient_slot_entity.dart';

abstract class BookingState extends Equatable {
  const BookingState();

  @override
  List<Object?> get props => <Object?>[];
}

class BookingInitial extends BookingState {
  const BookingInitial();
}

class BookingLoading extends BookingState {
  const BookingLoading();
}

class DoctorsLoaded extends BookingState {
  const DoctorsLoaded(this.doctors);

  final List<DoctorEntity> doctors;

  @override
  List<Object?> get props => <Object?>[doctors];
}

class SlotsLoaded extends BookingState {
  const SlotsLoaded({
    required this.doctorId,
    required this.slots,
  });

  final String doctorId;
  final List<PatientSlotEntity> slots;

  @override
  List<Object?> get props => <Object?>[doctorId, slots];
}

class BookingSuccess extends BookingState {
  const BookingSuccess(this.message);

  final String message;

  @override
  List<Object?> get props => <Object?>[message];
}

class BookingError extends BookingState {
  const BookingError(this.message);

  final String message;

  @override
  List<Object?> get props => <Object?>[message];
}
