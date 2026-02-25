import 'dart:async';

import 'package:bloc/bloc.dart';

import '../../domain/entities/slot_entity.dart';
import '../../domain/usecases/add_slot_usecase.dart';
import '../../domain/usecases/delete_slot_usecase.dart';
import '../../domain/usecases/get_slots_usecase.dart';
import 'slot_event.dart';
import 'slot_state.dart';

class SlotBloc extends Bloc<SlotEvent, SlotState> {
  SlotBloc({
    required GetSlotsUseCase getSlotsUseCase,
    required AddSlotUseCase addSlotUseCase,
    required DeleteSlotUseCase deleteSlotUseCase,
  }) : _getSlotsUseCase = getSlotsUseCase,
       _addSlotUseCase = addSlotUseCase,
       _deleteSlotUseCase = deleteSlotUseCase,
       super(const SlotInitial()) {
    on<LoadSlots>(_onLoadSlots);
    on<AddSlot>(_onAddSlot);
    on<DeleteSlot>(_onDeleteSlot);
    on<SlotsUpdated>(_onSlotsUpdated);
    on<SlotsFailed>(_onSlotsFailed);
  }

  final GetSlotsUseCase _getSlotsUseCase;
  final AddSlotUseCase _addSlotUseCase;
  final DeleteSlotUseCase _deleteSlotUseCase;

  StreamSubscription<List<SlotEntity>>? _slotSubscription;

  Future<void> _onLoadSlots(LoadSlots event, Emitter<SlotState> emit) async {
    emit(const SlotLoading());

    await _slotSubscription?.cancel();
    _slotSubscription = _getSlotsUseCase(
      GetSlotsParams(doctorUid: event.doctorUid),
    ).listen(
      (slots) => add(SlotsUpdated(slots)),
      onError: (error) => add(SlotsFailed(error.toString())),
    );
  }

  Future<void> _onAddSlot(AddSlot event, Emitter<SlotState> emit) async {
    final SlotState previous = state;
    emit(const SlotLoading());
    try {
      await _addSlotUseCase(
        AddSlotParams(
          doctorUid: event.doctorUid,
          date: event.date,
          startTime: event.startTime,
          endTime: event.endTime,
        ),
      );
      if (previous is SlotLoaded) {
        emit(previous);
      }
    } catch (_) {
      emit(const SlotError('Failed to add slot'));
    }
  }

  Future<void> _onDeleteSlot(DeleteSlot event, Emitter<SlotState> emit) async {
    final SlotState previous = state;
    try {
      await _deleteSlotUseCase(
        DeleteSlotParams(
          doctorUid: event.doctorUid,
          slotId: event.slotId,
        ),
      );
      if (previous is SlotLoaded) {
        emit(previous);
      }
    } catch (_) {
      emit(const SlotError('Failed to delete slot'));
    }
  }

  void _onSlotsUpdated(SlotsUpdated event, Emitter<SlotState> emit) {
    emit(SlotLoaded(event.slots));
  }

  void _onSlotsFailed(SlotsFailed event, Emitter<SlotState> emit) {
    emit(SlotError(event.message));
  }

  @override
  Future<void> close() async {
    await _slotSubscription?.cancel();
    return super.close();
  }
}
