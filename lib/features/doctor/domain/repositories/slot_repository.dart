import '../entities/slot_entity.dart';

abstract class SlotRepository {
  Stream<List<SlotEntity>> getSlots({
    required String doctorUid,
  });

  Future<void> addSlot({
    required String doctorUid,
    required String date,
    required String startTime,
    required String endTime,
  });

  Future<void> deleteSlot({
    required String doctorUid,
    required String slotId,
  });
}
