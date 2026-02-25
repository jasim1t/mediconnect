import '../repositories/slot_repository.dart';

class AddSlotUseCase {
  AddSlotUseCase(this._repository);

  final SlotRepository _repository;

  Future<void> call(AddSlotParams params) {
    return _repository.addSlot(
      doctorUid: params.doctorUid,
      date: params.date,
      startTime: params.startTime,
      endTime: params.endTime,
    );
  }
}

class AddSlotParams {
  const AddSlotParams({
    required this.doctorUid,
    required this.date,
    required this.startTime,
    required this.endTime,
  });

  final String doctorUid;
  final String date;
  final String startTime;
  final String endTime;
}
