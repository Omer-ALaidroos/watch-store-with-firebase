import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:watchstore/screens/auth/models/user.dart' as local_user;
import 'package:watchstore/screens/auth/models/user.dart';

class ProfileService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<local_user.User?> getUserProfile() async {
    try {
      final user = _auth.currentUser;
      if (user == null) return null;

      final docSnapshot = await _firestore.collection('users').doc(user.uid).get();

      if (docSnapshot.exists && docSnapshot.data() != null) {
        return local_user.User(
          docSnapshot.id,
          fullname: docSnapshot['fullname'] ?? '',
          phone: docSnapshot['phone'] ?? '',
          address: docSnapshot['address'] ?? '',
        );
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }
}