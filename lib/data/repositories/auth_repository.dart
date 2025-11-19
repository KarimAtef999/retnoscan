import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';

class AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<User?> registerUser({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    try {
      // إنشاء حساب في Firebase Auth
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = userCredential.user!;
      // تخزين بيانات إضافية في Firestore
      await _firestore.collection('users').doc(user.uid).set(
        UserModel(
          uid: user.uid,
          name: name,
          email: email,
          role: role,
        ).toMap(),
      );

      return user;
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }

  Future<User?> loginUser(String email, String password) async {
    final userCredential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return userCredential.user;
  }
}
