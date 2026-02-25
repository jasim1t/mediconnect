import '../entities/slot_entity.dart';
import '../repositories/slot_repository.dart';

class GetSlotsUseCase {
  GetSlotsUseCase(this._repository);

  final SlotRepository _repository;

  Stream<List<SlotEntity>> call(GetSlotsParams params) {
    return _repository.getSlots(doctorUid: params.doctorUid);
  }
}

class GetSlotsParams {
  const GetSlotsParams({
    required this.doctorUid,
  });

  final String doctorUid;
}
