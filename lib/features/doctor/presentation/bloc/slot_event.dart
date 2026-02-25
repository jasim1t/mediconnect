import 'package:equatable/equatable.dart';

import '../../domain/entities/slot_entity.dart';

abstract class SlotEvent extends Equatable {
  const SlotEvent();

  @override
  List<Object?> get props => <Object?>[];
}

class LoadSlots extends SlotEvent {
  const LoadSlots({
    required this.doctorUid,
  });

  final String doctorUid;

  @override
  List<Object?> get props => <Object?>[doctorUid];
}

class AddSlot extends SlotEvent {
  const AddSlot({
    required this.doctorUid,
    required this.date,
    required this.startTime,
    required this.endTime,
  });

  final String doctorUid;
  final String date;
  final String startTime;
  final String endTime;

  @override
  List<Object?> get props => <Object?>[doctorUid, date, startTime, endTime];
}

class DeleteSlot extends SlotEvent {
  const DeleteSlot({
    required this.doctorUid,
    required this.slotId,
  });

  final String doctorUid;
  final String slotId;

  @override
  List<Object?> get props => <Object?>[doctorUid, slotId];
}

class SlotsUpdated extends SlotEvent {
  const SlotsUpdated(this.slots);

  final List<SlotEntity> slots;

  @override
  List<Object?> get props => <Object?>[slots];
}

class SlotsFailed extends SlotEvent {
  const SlotsFailed(this.message);

  final String message;

  @override
  List<Object?> get props => <Object?>[message];
}
