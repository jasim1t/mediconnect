import '../../domain/entities/slot_entity.dart';

class SlotModel extends SlotEntity {
  const SlotModel({
    required super.id,
    required super.date,
    required super.startTime,
    required super.endTime,
    required super.isBooked,
  });

  factory SlotModel.fromFirestore({
    required String id,
    required Map<String, dynamic> data,
  }) {
    return SlotModel(
      id: id,
      date: data['date']?.toString() ?? '',
      startTime: data['startTime']?.toString() ?? '',
      endTime: data['endTime']?.toString() ?? '',
      isBooked: data['isBooked'] == true,
    );
  }
}
