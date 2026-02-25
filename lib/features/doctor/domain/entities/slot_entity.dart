import 'package:equatable/equatable.dart';

class SlotEntity extends Equatable {
  const SlotEntity({
    required this.id,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.isBooked,
  });

  final String id;
  final String date;
  final String startTime;
  final String endTime;
  final bool isBooked;

  @override
  List<Object?> get props => <Object?>[id, date, startTime, endTime, isBooked];
}
