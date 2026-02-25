import '../entities/doctor_entity.dart';
import '../entities/patient_slot_entity.dart';

abstract class BookingRepository {
  Future<List<DoctorEntity>> getApprovedDoctors();

  Future<List<PatientSlotEntity>> getAvailableSlots({
    required String doctorId,
  });

  Future<void> bookSlot({
    required String doctorId,
    required PatientSlotEntity slot,
  });
}
