import '../repositories/slot_repository.dart';

class DeleteSlotUseCase {
  DeleteSlotUseCase(this._repository);

  final SlotRepository _repository;

  Future<void> call(DeleteSlotParams params) {
    return _repository.deleteSlot(
      doctorUid: params.doctorUid,
      slotId: params.slotId,
    );
  }
}

class DeleteSlotParams {
  const DeleteSlotParams({
    required this.doctorUid,
    required this.slotId,
  });

  final String doctorUid;
  final String slotId;
}
