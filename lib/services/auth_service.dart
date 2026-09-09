import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Stream to listen to auth state changes.
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Returns the current signed in user, if any.
  User? get currentUser => _auth.currentUser;

  /// Returns true if a user is currently authenticated.
  bool get isAuthenticated => _auth.currentUser != null;

  /// Returns the current user's UID or null.
  String? get currentUserId => _auth.currentUser?.uid;

  /// Signs in the visitor anonymously.
  /// If already signed in, returns the existing user.
  Future<User?> signInAnonymously() async {
    try {
      if (Firebase.apps.isEmpty) {
        debugPrint('Firebase not initialized yet; skipping anonymous sign-in.');
        return null;
      }

      if (_auth.currentUser != null) {
        debugPrint('User already authenticated: ${_auth.currentUser?.uid} (anonymous: ${_auth.currentUser?.isAnonymous})');
        return _auth.currentUser;
      }

      final UserCredential credential = await _auth.signInAnonymously();
      debugPrint('Signed in anonymously with UID: ${credential.user?.uid}');
      return credential.user;
    } on FirebaseAuthException catch (e) {
      debugPrint('FirebaseAuthException during anonymous sign-in: [${e.code}] ${e.message}');
      return null;
    } catch (e) {
      debugPrint('Unexpected error during anonymous sign-in: $e');
      return null;
    }
  }

  /// Signs out the user (if needed).
  Future<void> signOut() async {
    try {
      await _auth.signOut();
      debugPrint('Signed out successfully.');
    } catch (e) {
      debugPrint('Error signing out: $e');
    }
  }
}
