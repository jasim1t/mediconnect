import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../features/patient/booking_injection.dart';
import '../features/patient/presentation/bloc/booking_bloc.dart';
import '../features/patient/presentation/pages/patient_doctors_page.dart';

class PatientHomeScreen extends StatefulWidget {
  const PatientHomeScreen({super.key});

  @override
  State<PatientHomeScreen> createState() => _PatientHomeScreenState();
}

class _PatientHomeScreenState extends State<PatientHomeScreen> {
  void _openBooking() {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => BlocProvider<BookingBloc>(
          create: (_) => createBookingBloc(),
          child: const PatientDoctorsPage(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Patient Home')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Text('Welcome, Patient!'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _openBooking,
              child: const Text('Book Appointment'),
            ),
          ],
        ),
      ),
    );
  }
}
