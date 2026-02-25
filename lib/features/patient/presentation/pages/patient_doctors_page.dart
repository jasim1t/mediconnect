import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/doctor_entity.dart';
import '../bloc/booking_bloc.dart';
import '../bloc/booking_event.dart';
import '../bloc/booking_state.dart';
import 'patient_slots_page.dart';

class PatientDoctorsPage extends StatefulWidget {
  const PatientDoctorsPage({super.key});

  @override
  State<PatientDoctorsPage> createState() => _PatientDoctorsPageState();
}

class _PatientDoctorsPageState extends State<PatientDoctorsPage> {
  @override
  void initState() {
    super.initState();
    context.read<BookingBloc>().add(const LoadDoctors());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Approved Doctors')),
      body: BlocBuilder<BookingBloc, BookingState>(
        builder: (BuildContext context, BookingState state) {
          if (state is BookingLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is BookingError) {
            return Center(child: Text(state.message));
          }

          if (state is DoctorsLoaded) {
            if (state.doctors.isEmpty) {
              return const Center(child: Text('No approved doctors found'));
            }

            return ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: state.doctors.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (BuildContext context, int index) {
                final DoctorEntity doctor = state.doctors[index];
                return Card(
                  child: ListTile(
                    title: Text(doctor.name),
                    subtitle: Text(
                      '${doctor.specialization}\n${doctor.email}',
                    ),
                    isThreeLine: true,
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => BlocProvider<BookingBloc>.value(
                            value: context.read<BookingBloc>(),
                            child: PatientSlotsPage(
                              doctorId: doctor.id,
                              doctorName: doctor.name,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
