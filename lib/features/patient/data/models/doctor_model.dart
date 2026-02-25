import '../../domain/entities/doctor_entity.dart';

class DoctorModel extends DoctorEntity {
  const DoctorModel({
    required super.id,
    required super.name,
    required super.email,
    required super.specialization,
  });

  factory DoctorModel.fromFirestore({
    required String id,
    required Map<String, dynamic> data,
  }) {
    return DoctorModel(
      id: id,
      name: data['name']?.toString() ?? 'Doctor',
      email: data['email']?.toString() ?? '',
      specialization: data['specialization']?.toString() ?? 'General Physician',
    );
  }
}
