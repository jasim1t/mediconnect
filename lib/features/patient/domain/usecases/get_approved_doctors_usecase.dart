import '../entities/doctor_entity.dart';
import '../repositories/booking_repository.dart';

class GetApprovedDoctorsUseCase {
  GetApprovedDoctorsUseCase(this._repository);

  final BookingRepository _repository;

  Future<List<DoctorEntity>> call() {
    return _repository.getApprovedDoctors();
  }
}
