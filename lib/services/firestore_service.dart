import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'auth_service.dart';
import '../firebase_options.dart';

class ContactSubmissionResult {
  final bool isSuccess;
  final String message;
  final bool isFallbackMode;

  const ContactSubmissionResult({
    required this.isSuccess,
    required this.message,
    this.isFallbackMode = false,
  });
}

class FirestoreService {
  static final FirestoreService _instance = FirestoreService._internal();
  factory FirestoreService() => _instance;
  FirestoreService._internal();

  /// Initializes Firebase with the configured platform options.
  static Future<void> initializeFirebase() async {
    try {
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        );
      }
    } catch (e) {
      debugPrint('Firebase initialization exception: $e');
    }
  }

  /// Sends a contact message to Cloud Firestore.
  /// Falls back smoothly to mock mode if Firebase is not yet configured with API keys.
  Future<ContactSubmissionResult> submitContactForm({
    required String name,
    required String email,
    required String subject,
    required String message,
  }) async {
    // Ensure anonymous authentication is active
    if (Firebase.apps.isNotEmpty && !AuthService().isAuthenticated) {
      await AuthService().signInAnonymously();
    }

    final submissionData = {
      'name': name.trim(),
      'email': email.trim(),
      'subject': subject.trim().isEmpty ? 'General Inquiry' : subject.trim(),
      'message': message.trim(),
      'uid': AuthService().currentUserId ?? 'anonymous',
      'createdAt': DateTime.now().toUtc().toIso8601String(),
      'platform': 'Flutter Web Portfolio',
    };

    try {
      if (Firebase.apps.isNotEmpty) {
        final firestore = FirebaseFirestore.instance;
        await firestore.collection('contacts').add({
          ...submissionData,
          'serverTimestamp': FieldValue.serverTimestamp(),
        });

        return const ContactSubmissionResult(
          isSuccess: true,
          message: 'Thank you! Your message has been sent directly to Phil.',
        );
      } else {
        // Graceful fallback for local development preview
        await Future.delayed(const Duration(milliseconds: 600));
        debugPrint('[FirestoreService Mock Submission]: $submissionData');
        return const ContactSubmissionResult(
          isSuccess: true,
          message:
              'Thank you! Your message was received (Development Preview Mode). Connect your Firebase project credentials to persist to live Firestore.',
          isFallbackMode: true,
        );
      }
    } catch (e) {
      debugPrint('Firestore submission error: $e');
      return ContactSubmissionResult(
        isSuccess: false,
        message: 'Could not send message ($e). Please email phil@philhope.dev directly.',
      );
    }
  }
}
