import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/patient_slot_entity.dart';
import '../bloc/booking_bloc.dart';
import '../bloc/booking_event.dart';
import '../bloc/booking_state.dart';

class PatientSlotsPage extends StatefulWidget {
  const PatientSlotsPage({
    required this.doctorId,
    required this.doctorName,
    super.key,
  });

  final String doctorId;
  final String doctorName;

  @override
  State<PatientSlotsPage> createState() => _PatientSlotsPageState();
}

class _PatientSlotsPageState extends State<PatientSlotsPage> {
  @override
  void initState() {
    super.initState();
    context.read<BookingBloc>().add(LoadSlots(widget.doctorId));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<BookingBloc, BookingState>(
      listener: (BuildContext context, BookingState state) {
        if (state is BookingSuccess) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        } else if (state is BookingError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text('${widget.doctorName} Slots')),
        body: BlocBuilder<BookingBloc, BookingState>(
          builder: (BuildContext context, BookingState state) {
            if (state is BookingLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is SlotsLoaded && state.doctorId == widget.doctorId) {
              if (state.slots.isEmpty) {
                return const Center(child: Text('No available slots'));
              }

              return ListView.separated(
                padding: const EdgeInsets.all(12),
                itemCount: state.slots.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (BuildContext context, int index) {
                  final PatientSlotEntity slot = state.slots[index];
                  return Card(
                    child: ListTile(
                      title: Text('${slot.date}  ${slot.startTime} - ${slot.endTime}'),
                      subtitle: const Text('Available'),
                      trailing: ElevatedButton(
                        onPressed: () {
                          context.read<BookingBloc>().add(
                            BookSlot(doctorId: widget.doctorId, slot: slot),
                          );
                        },
                        child: const Text('Book'),
                      ),
                    ),
                  );
                },
              );
            }

            if (state is BookingError) {
              return Center(child: Text(state.message));
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
