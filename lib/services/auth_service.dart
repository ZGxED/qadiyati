import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/app_user.dart';

/// Accounts: Firebase Authentication plus the user's document in Firestore.
class AuthService {
  final _auth = FirebaseAuth.instance;
  final _users = FirebaseFirestore.instance.collection('users');

  /// Sends the user's id after login and null after logout.
  Stream<String?> get userId => _auth.authStateChanges().map((u) => u?.uid);

  Stream<AppUser?> profile(String uid) => _users.doc(uid).snapshots().map((d) {
    final data = d.data();
    return data == null ? null : AppUser.fromMap(data);
  });

  Future<void> register(String name, String email, String password) async {
    final result = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    await _users.doc(result.user!.uid).set({
      'name': name,
      'email': email,
      'role': 'customer',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> login(String email, String password) =>
      _auth.signInWithEmailAndPassword(email: email, password: password);

  /// Firebase emails a link for choosing a new password.
  Future<void> sendPasswordReset(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (error) {
      // Do not reveal that this email has no account.
      if (error.code != 'user-not-found') rethrow;
    }
  }

  Future<void> logout() => _auth.signOut();
}

/// Turns Firebase error codes into messages people understand.
String authErrorMessage(Object error) {
  if (error is! FirebaseAuthException) return 'Something went wrong. Try again.';
  return switch (error.code) {
    'email-already-in-use' => 'This email already has an account.',
    'invalid-credential' ||
    'user-not-found' ||
    'wrong-password' => 'Wrong email or password.',
    'invalid-email' => 'Enter a valid email.',
    'weak-password' => 'Choose a stronger password.',
    'network-request-failed' => 'Check your internet connection.',
    'too-many-requests' => 'Too many attempts. Try again later.',
    _ => 'Something went wrong. Try again.',
  };
}
