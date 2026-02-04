import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthService with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  User? _user;

  User? get user => _user;
  User? get currentUser => _auth.currentUser;

  AuthService() {
    _auth.authStateChanges().listen((User? user) {
      _user = user;
      notifyListeners();
    });
  }

  // Human-readable error messages
  String _getReadableError(String code) {
    switch (code) {
      case 'user-not-found':
        return 'No account found with this email.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'email-already-in-use':
        return 'This email is already registered.';
      case 'invalid-email':
        return 'Invalid email address.';
      case 'weak-password':
        return 'Password should be at least 6 characters.';
      case 'network-request-failed':
        return 'Network error. Check your internet connection.';
      default:
        return 'Authentication error. Please try again.';
    }
  }

  // Register
  Future<String?> register(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(email: email, password: password);
      return null;
    } on FirebaseAuthException catch (e) {
      print('Firebase Auth Error (Register): ${e.code} - ${e.message}');
      return _getReadableError(e.code);
    } catch (e) {
      print('General Auth Error (Register): $e');
      return 'An unexpected error occurred.';
    }
  }

  // Login
  Future<String?> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return null;
    } on FirebaseAuthException catch (e) {
      print('Firebase Auth Error (Login): ${e.code} - ${e.message}');
      return _getReadableError(e.code);
    } catch (e) {
      print('General Auth Error (Login): $e');
      return 'An unexpected error occurred.';
    }
  }

  // Logout
  Future<void> logout() async {
    await _auth.signOut();
  }
}
