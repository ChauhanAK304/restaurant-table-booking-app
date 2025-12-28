import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final firestore = FirebaseFirestore.instance;

  Future<void> bookTable({
    required int tableNo,
    required DateTime date,
    required String slot,
    required int guests,
  }) async {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    await firestore.collection('bookings').add({
      'userId': uid,
      'tableNo': tableNo,
      'date': Timestamp.fromDate(date),
      'slot': slot,
      'guests': guests,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
