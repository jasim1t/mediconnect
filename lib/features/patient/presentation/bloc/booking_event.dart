import 'package:equatable/equatable.dart';

import '../../domain/entities/patient_slot_entity.dart';

abstract class BookingEvent extends Equatable {
  const BookingEvent();

  @override
  List<Object?> get props => <Object?>[];
}

class LoadDoctors extends BookingEvent {
  const LoadDoctors();
}

class LoadSlots extends BookingEvent {
  const LoadSlots(this.doctorId);

  final String doctorId;

  @override
  List<Object?> get props => <Object?>[doctorId];
}

class BookSlot extends BookingEvent {
  const BookSlot({
    required this.doctorId,
    required this.slot,
  });

  final String doctorId;
  final PatientSlotEntity slot;

  @override
  List<Object?> get props => <Object?>[doctorId, slot];
}
