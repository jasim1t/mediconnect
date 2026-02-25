import '../../domain/entities/doctor_entity.dart';
import '../../domain/entities/patient_slot_entity.dart';
import '../../domain/repositories/booking_repository.dart';
import '../datasources/booking_remote_data_source.dart';
import '../models/patient_slot_model.dart';

class BookingRepositoryImpl implements BookingRepository {
  BookingRepositoryImpl(this._remoteDataSource);

  final BookingRemoteDataSource _remoteDataSource;

  @override
  Future<List<DoctorEntity>> getApprovedDoctors() {
    return _remoteDataSource.getApprovedDoctors();
  }

  @override
  Future<List<PatientSlotEntity>> getAvailableSlots({
    required String doctorId,
  }) {
    return _remoteDataSource.getAvailableSlots(doctorId: doctorId);
  }

  @override
  Future<void> bookSlot({
    required String doctorId,
    required PatientSlotEntity slot,
  }) {
    return _remoteDataSource.bookSlot(
      doctorId: doctorId,
      slot: PatientSlotModel(
        id: slot.id,
        date: slot.date,
        startTime: slot.startTime,
        endTime: slot.endTime,
        isBooked: slot.isBooked,
      ),
    );
  }
}
