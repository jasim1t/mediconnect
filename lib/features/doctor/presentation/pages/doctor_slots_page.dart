import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../bloc/slot_bloc.dart';
import '../bloc/slot_event.dart';
import '../bloc/slot_state.dart';

class DoctorSlotsPage extends StatefulWidget {
  const DoctorSlotsPage({
    required this.doctorUid,
    super.key,
  });

  final String doctorUid;

  @override
  State<DoctorSlotsPage> createState() => _DoctorSlotsPageState();
}

class _DoctorSlotsPageState extends State<DoctorSlotsPage> {
  DateTime? _selectedDate;
  TimeOfDay? _startTime;
  TimeOfDay? _endTime;

  @override
  void initState() {
    super.initState();
    context.read<SlotBloc>().add(LoadSlots(doctorUid: widget.doctorUid));
  }

  Future<void> _pickDate() async {
    final DateTime now = DateTime.now();
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: DateTime(now.year + 5),
    );
    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
      });
    }
  }

  Future<void> _pickStartTime() async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: _startTime ?? TimeOfDay.now(),
    );
    if (pickedTime != null) {
      setState(() {
        _startTime = pickedTime;
      });
    }
  }

  Future<void> _pickEndTime() async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: _endTime ?? TimeOfDay.now(),
    );
    if (pickedTime != null) {
      setState(() {
        _endTime = pickedTime;
      });
    }
  }

  void _addSlot() {
    if (_selectedDate == null || _startTime == null || _endTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select date, start time and end time')),
      );
      return;
    }

    final int startMinutes = _startTime!.hour * 60 + _startTime!.minute;
    final int endMinutes = _endTime!.hour * 60 + _endTime!.minute;
    if (endMinutes <= startMinutes) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('End time must be after start time')),
      );
      return;
    }

    final String date = DateFormat('yyyy-MM-dd').format(_selectedDate!);
    final String startTime = _formatTime(_startTime!);
    final String endTime = _formatTime(_endTime!);

    context.read<SlotBloc>().add(
      AddSlot(
        doctorUid: widget.doctorUid,
        date: date,
        startTime: startTime,
        endTime: endTime,
      ),
    );
  }

  String _formatTime(TimeOfDay time) {
    final DateTime dateTime = DateTime(2000, 1, 1, time.hour, time.minute);
    return DateFormat('HH:mm').format(dateTime);
  }

  String _displayDate(DateTime? date) {
    if (date == null) {
      return 'Select Date';
    }
    return DateFormat('yyyy-MM-dd').format(date);
  }

  String _displayTime(TimeOfDay? time) {
    if (time == null) {
      return '--:--';
    }
    return _formatTime(time);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Manage Time Slots')),
      body: BlocListener<SlotBloc, SlotState>(
        listener: (BuildContext context, SlotState state) {
          if (state is SlotError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: OutlinedButton(
                              onPressed: _pickDate,
                              child: Text(_displayDate(_selectedDate)),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: OutlinedButton(
                              onPressed: _pickStartTime,
                              child: Text(
                                'Start: ${_displayTime(_startTime)}',
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: _pickEndTime,
                              child: Text(
                                'End: ${_displayTime(_endTime)}',
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: _addSlot,
                        child: const Text('Add Slot'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: BlocBuilder<SlotBloc, SlotState>(
                  builder: (BuildContext context, SlotState state) {
                    if (state is SlotLoading && state is! SlotLoaded) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state is SlotLoaded) {
                      if (state.slots.isEmpty) {
                        return const Center(child: Text('No slots found'));
                      }

                      return ListView.separated(
                        itemCount: state.slots.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (BuildContext context, int index) {
                          final slot = state.slots[index];
                          return Card(
                            child: ListTile(
                              title: Text('${slot.date}  ${slot.startTime} - ${slot.endTime}'),
                              subtitle: Text(slot.isBooked ? 'Booked' : 'Available'),
                              trailing: IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                  context.read<SlotBloc>().add(
                                    DeleteSlot(
                                      doctorUid: widget.doctorUid,
                                      slotId: slot.id,
                                    ),
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      );
                    }

                    return const SizedBox.shrink();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
