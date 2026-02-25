import 'package:bloc/bloc.dart';

import '../../domain/usecases/book_slot_usecase.dart';
import '../../domain/usecases/get_approved_doctors_usecase.dart';
import '../../domain/usecases/get_available_slots_usecase.dart';
import 'booking_event.dart';
import 'booking_state.dart';

class BookingBloc extends Bloc<BookingEvent, BookingState> {
  BookingBloc({
    required GetApprovedDoctorsUseCase getApprovedDoctorsUseCase,
    required GetAvailableSlotsUseCase getAvailableSlotsUseCase,
    required BookSlotUseCase bookSlotUseCase,
  }) : _getApprovedDoctorsUseCase = getApprovedDoctorsUseCase,
       _getAvailableSlotsUseCase = getAvailableSlotsUseCase,
       _bookSlotUseCase = bookSlotUseCase,
       super(const BookingInitial()) {
    on<LoadDoctors>(_onLoadDoctors);
    on<LoadSlots>(_onLoadSlots);
    on<BookSlot>(_onBookSlot);
  }

  final GetApprovedDoctorsUseCase _getApprovedDoctorsUseCase;
  final GetAvailableSlotsUseCase _getAvailableSlotsUseCase;
  final BookSlotUseCase _bookSlotUseCase;

  Future<void> _onLoadDoctors(
    LoadDoctors event,
    Emitter<BookingState> emit,
  ) async {
    emit(const BookingLoading());
    try {
      final doctors = await _getApprovedDoctorsUseCase();
      emit(DoctorsLoaded(doctors));
    } catch (e) {
      emit(BookingError(e.toString()));
    }
  }

  Future<void> _onLoadSlots(
    LoadSlots event,
    Emitter<BookingState> emit,
  ) async {
    emit(const BookingLoading());
    try {
      final slots = await _getAvailableSlotsUseCase(
        GetAvailableSlotsParams(doctorId: event.doctorId),
      );
      emit(SlotsLoaded(doctorId: event.doctorId, slots: slots));
    } catch (e) {
      emit(BookingError(e.toString()));
    }
  }

  Future<void> _onBookSlot(
    BookSlot event,
    Emitter<BookingState> emit,
  ) async {
    emit(const BookingLoading());
    try {
      await _bookSlotUseCase(
        BookSlotParams(
          doctorId: event.doctorId,
          slot: event.slot,
        ),
      );
      emit(const BookingSuccess('Slot booked successfully'));
      final slots = await _getAvailableSlotsUseCase(
        GetAvailableSlotsParams(doctorId: event.doctorId),
      );
      emit(SlotsLoaded(doctorId: event.doctorId, slots: slots));
    } catch (e) {
      emit(BookingError(e.toString()));
    }
  }
}
