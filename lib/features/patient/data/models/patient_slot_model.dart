import '../../domain/entities/patient_slot_entity.dart';

class PatientSlotModel extends PatientSlotEntity {
  const PatientSlotModel({
    required super.id,
    required super.date,
    required super.startTime,
    required super.endTime,
    required super.isBooked,
  });

  factory PatientSlotModel.fromFirestore({
    required String id,
    required Map<String, dynamic> data,
  }) {
    return PatientSlotModel(
      id: id,
      date: data['date']?.toString() ?? '',
      startTime: data['startTime']?.toString() ?? '',
      endTime: data['endTime']?.toString() ?? '',
      isBooked: data['isBooked'] == true,
    );
  }
}
