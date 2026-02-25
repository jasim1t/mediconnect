import '../entities/patient_slot_entity.dart';
import '../repositories/booking_repository.dart';

class BookSlotUseCase {
  BookSlotUseCase(this._repository);

  final BookingRepository _repository;

  Future<void> call(BookSlotParams params) {
    return _repository.bookSlot(
      doctorId: params.doctorId,
      slot: params.slot,
    );
  }
}

class BookSlotParams {
  const BookSlotParams({
    required this.doctorId,
    required this.slot,
  });

  final String doctorId;
  final PatientSlotEntity slot;
}
