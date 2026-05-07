import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
class MyOrderService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Stream<QuerySnapshot> getMyOrders() {
    final user = _auth.currentUser;
    if (user == null) throw Exception("User not logged in");
    return _firestore
        .collection('orders')
        .where('userId', isEqualTo: user.uid)
        .snapshots();
  }
}