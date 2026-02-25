import '../entities/patient_slot_entity.dart';
import '../repositories/booking_repository.dart';

class GetAvailableSlotsUseCase {
  GetAvailableSlotsUseCase(this._repository);

  final BookingRepository _repository;

  Future<List<PatientSlotEntity>> call(GetAvailableSlotsParams params) {
    return _repository.getAvailableSlots(doctorId: params.doctorId);
  }
}

class GetAvailableSlotsParams {
  const GetAvailableSlotsParams({
    required this.doctorId,
  });

  final String doctorId;
}
