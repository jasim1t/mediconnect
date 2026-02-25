import 'package:equatable/equatable.dart';

import '../../domain/entities/slot_entity.dart';

abstract class SlotState extends Equatable {
  const SlotState();

  @override
  List<Object?> get props => <Object?>[];
}

class SlotInitial extends SlotState {
  const SlotInitial();
}

class SlotLoading extends SlotState {
  const SlotLoading();
}

class SlotLoaded extends SlotState {
  const SlotLoaded(this.slots);

  final List<SlotEntity> slots;

  @override
  List<Object?> get props => <Object?>[slots];
}

class SlotError extends SlotState {
  const SlotError(this.message);

  final String message;

  @override
  List<Object?> get props => <Object?>[message];
}
