import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/constants/firestore_constants.dart';
import '../models/slot_model.dart';

abstract class SlotRemoteDataSource {
  Stream<List<SlotModel>> getSlots({
    required String doctorUid,
  });

  Future<void> addSlot({
    required String doctorUid,
    required String date,
    required String startTime,
    required String endTime,
  });

  Future<void> deleteSlot({
    required String doctorUid,
    required String slotId,
  });
}

class SlotRemoteDataSourceImpl implements SlotRemoteDataSource {
  SlotRemoteDataSourceImpl({
    required FirebaseFirestore firestore,
  }) : _firestore = firestore;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> _slotsCollection(String doctorUid) {
    return _firestore
        .collection(FirestoreConstants.usersCollection)
        .doc(doctorUid)
        .collection('slots');
  }

  @override
  Stream<List<SlotModel>> getSlots({
    required String doctorUid,
  }) {
    return _slotsCollection(doctorUid).snapshots().map((snapshot) {
      final List<SlotModel> slots = snapshot.docs
          .map(
            (doc) => SlotModel.fromFirestore(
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
    });
  }

  @override
  Future<void> addSlot({
    required String doctorUid,
    required String date,
    required String startTime,
    required String endTime,
  }) {
    return _slotsCollection(doctorUid).add(<String, dynamic>{
      'date': date,
      'startTime': startTime,
      'endTime': endTime,
      'isBooked': false,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<void> deleteSlot({
    required String doctorUid,
    required String slotId,
  }) {
    return _slotsCollection(doctorUid).doc(slotId).delete();
  }
}
