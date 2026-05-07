import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:watchstore/screens/auth/models/user.dart' as local_user;

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  static const String _isLoggedInKey = 'is_logged_in';

  /// Registers a new user with email and password, then creates a profile in Firestore.
  Future<UserCredential?> registerUser({
    required String email,
    required String password,
    required String fullname,
    required String phone,
    required String address,
  }) async {
    try {
      // Create the user in Firebase Auth
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (userCredential.user != null) {
        local_user.User newUser = local_user.User(
          userCredential.user!.uid,
          fullname: fullname,
          phone: phone,
          address: address,
        );

        await _firestore
            .collection('users')
            .doc(userCredential.user!.uid)
            .set(newUser.toJson());
      }
      
      await saveLoginStatus(true);

      return userCredential;
    } catch (e) {
      rethrow;
    }
  }

  Future<UserCredential?> loginUser(
      {required String email, required String password}) async {
    try {
      final UserCredential userCredential =
          await _auth.signInWithEmailAndPassword(email: email, password: password);
      
      if (userCredential.user != null) {
        await saveLoginStatus(true);
      }
      return userCredential;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> saveLoginStatus(bool status) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, status);
  }

  Future<bool> getLoginStatus() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedInKey) ?? false;
  }

  Future<void> logout() async {
    await _auth.signOut();
    await saveLoginStatus(false);
  }
}