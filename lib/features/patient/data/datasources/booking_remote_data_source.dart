import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/constants/firestore_constants.dart';
import '../models/doctor_model.dart';
import '../models/patient_slot_model.dart';

abstract class BookingRemoteDataSource {
  Future<List<DoctorModel>> getApprovedDoctors();

  Future<List<PatientSlotModel>> getAvailableSlots({
    required String doctorId,
  });

  Future<void> bookSlot({
    required String doctorId,
    required PatientSlotModel slot,
  });
}

class BookingRemoteDataSourceImpl implements BookingRemoteDataSource {
  BookingRemoteDataSourceImpl({
    required FirebaseFirestore firestore,
    required FirebaseAuth firebaseAuth,
  }) : _firestore = firestore,
       _firebaseAuth = firebaseAuth;

  final FirebaseFirestore _firestore;
  final FirebaseAuth _firebaseAuth;

  @override
  Future<List<DoctorModel>> getApprovedDoctors() async {
    final QuerySnapshot<Map<String, dynamic>> snapshot = await _firestore
        .collection(FirestoreConstants.usersCollection)
        .where('role', isEqualTo: 'doctor')
        .where('approved', isEqualTo: true)
        .get();

    return snapshot.docs
        .map(
          (doc) => DoctorModel.fromFirestore(
            id: doc.id,
            data: doc.data(),
          ),
        )
        .toList();
  }

  @override
  Future<List<PatientSlotModel>> getAvailableSlots({
    required String doctorId,
  }) async {
    final QuerySnapshot<Map<String, dynamic>> snapshot = await _firestore
        .collection(FirestoreConstants.usersCollection)
        .doc(doctorId)
        .collection('slots')
        .where('isBooked', isEqualTo: false)
        .get();

    final List<PatientSlotModel> slots = snapshot.docs
        .map(
          (doc) => PatientSlotModel.fromFirestore(
            id: doc.id,
            data: doc.data(),
          ),
        )
        .toList();

    slots.sort((a, b) {
      final int byDate = a.date.compareTo(b.date);
      if (byDate != 0) {
        return byDate;
      }
      return a.startTime.compareTo(b.startTime);
    });

    return slots;
  }

  @override
  Future<void> bookSlot({
    required String doctorId,
    required PatientSlotModel slot,
  }) async {
    final User? currentUser = _firebaseAuth.currentUser;
    if (currentUser == null) {
      throw Exception('No authenticated patient found');
    }

    final DocumentReference<Map<String, dynamic>> slotRef = _firestore
        .collection(FirestoreConstants.usersCollection)
        .doc(doctorId)
        .collection('slots')
        .doc(slot.id);

    final CollectionReference<Map<String, dynamic>> bookingsCollection =
        _firestore.collection('bookings');

    await _firestore.runTransaction((transaction) async {
      final DocumentSnapshot<Map<String, dynamic>> slotSnapshot =
          await transaction.get(slotRef);

      if (!slotSnapshot.exists) {
        throw Exception('Slot no longer exists');
      }

      final Map<String, dynamic>? slotData = slotSnapshot.data();
      if (slotData == null) {
        throw Exception('Slot data is invalid');
      }

      final bool alreadyBooked = slotData['isBooked'] == true;
      if (alreadyBooked) {
        throw Exception('Slot already booked');
      }

      transaction.update(slotRef, <String, dynamic>{'isBooked': true});

      final DocumentReference<Map<String, dynamic>> bookingRef =
          bookingsCollection.doc();

      transaction.set(bookingRef, <String, dynamic>{
        'doctorId': doctorId,
        'patientId': currentUser.uid,
        'slotId': slot.id,
        'date': slot.date,
        'startTime': slot.startTime,
        'endTime': slot.endTime,
        'status': 'pending',
        'createdAt': FieldValue.serverTimestamp(),
      });
    });
  }
}
