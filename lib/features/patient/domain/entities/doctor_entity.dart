import 'package:equatable/equatable.dart';

class DoctorEntity extends Equatable {
  const DoctorEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.specialization,
  });

  final String id;
  final String name;
  final String email;
  final String specialization;

  @override
  List<Object?> get props => <Object?>[id, name, email, specialization];
}
