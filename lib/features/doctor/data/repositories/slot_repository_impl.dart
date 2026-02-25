import '../../domain/entities/slot_entity.dart';
import '../../domain/repositories/slot_repository.dart';
import '../datasources/slot_remote_data_source.dart';

class SlotRepositoryImpl implements SlotRepository {
  SlotRepositoryImpl(this._remoteDataSource);

  final SlotRemoteDataSource _remoteDataSource;

  @override
  Stream<List<SlotEntity>> getSlots({
    required String doctorUid,
  }) {
    return _remoteDataSource.getSlots(doctorUid: doctorUid);
  }

  @override
  Future<void> addSlot({
    required String doctorUid,
    required String date,
    required String startTime,
    required String endTime,
  }) {
    return _remoteDataSource.addSlot(
      doctorUid: doctorUid,
      date: date,
      startTime: startTime,
      endTime: endTime,
    );
  }

  @override
  Future<void> deleteSlot({
    required String doctorUid,
    required String slotId,
  }) {
    return _remoteDataSource.deleteSlot(
      doctorUid: doctorUid,
      slotId: slotId,
    );
  }
}
