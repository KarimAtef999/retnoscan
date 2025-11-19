import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

/// Riverpod provider for authentication controller
final authProvider = AsyncNotifierProvider<AuthController, User?>(
  AuthController.new,
);

class AuthController extends AsyncNotifier<User?> {
  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;

  @override
  Future<User?> build() async {
    // Called when provider is first created
    return _auth.currentUser;
  }

  /// ✅ Register a new user
  Future<void> registerUser({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    state = const AsyncLoading();

    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = credential.user!.uid;

      await _firestore.collection('users').doc(uid).set({
        'uid': uid,
        'name': name,
        'email': email,
        'role': role,
        'createdAt': DateTime.now(),
      });

      state = AsyncData(_auth.currentUser);
    } on FirebaseAuthException catch (e) {
      state = AsyncError(e.message ?? 'Registration failed', StackTrace.current);
    }
  }

  /// ✅ Login existing user
  Future<void> loginUser({
    required String email,
    required String password,
  }) async {
    state = const AsyncLoading();

    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      state = AsyncData(_auth.currentUser);
    } on FirebaseAuthException catch (e) {
      state = AsyncError(e.message ?? 'Login failed', StackTrace.current);
    }
  }

  /// ✅ Logout
  Future<void> logout() async {
    await _auth.signOut();
    state = const AsyncData(null);
  }
}
