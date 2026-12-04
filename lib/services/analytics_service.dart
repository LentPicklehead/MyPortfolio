import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

/// Service for tracking user interactions and screen views with Firebase Google Analytics.
class AnalyticsService {
  static final AnalyticsService _instance = AnalyticsService._internal();
  factory AnalyticsService() => _instance;
  AnalyticsService._internal();

  /// Safely check if Firebase has been initialized before invoking analytics methods.
  bool get isInitialized => Firebase.apps.isNotEmpty;

  FirebaseAnalytics? get _analytics =>
      isInitialized ? FirebaseAnalytics.instance : null;

  /// Returns a [FirebaseAnalyticsObserver] for tracking standard Navigator route transitions,
  /// or null if Firebase is not yet initialized.
  NavigatorObserver? get observer {
    final analytics = _analytics;
    if (analytics == null) return null;
    return FirebaseAnalyticsObserver(analytics: analytics);
  }

  /// Logs a screen view event to Google Analytics.
  ///
  /// [screenName]: Human-readable name of the screen (e.g., 'Home', 'Projects').
  /// [screenClass]: Class name or category of the screen (e.g., 'HomePage', 'ProjectsPage').
  Future<void> logScreenView({
    required String screenName,
    String? screenClass,
    Map<String, Object>? parameters,
  }) async {
    try {
      if (!isInitialized) {
        debugPrint('[Analytics] Firebase not initialized; skipping logScreenView("$screenName").');
        return;
      }

      await _analytics?.logScreenView(
        screenName: screenName,
        screenClass: screenClass ?? screenName,
        parameters: parameters,
      );
      debugPrint('[Analytics] Screen view logged: $screenName (${screenClass ?? screenName})');
    } catch (e) {
      debugPrint('[Analytics] Error logging screen view ($screenName): $e');
    }
  }

  /// Logs a custom event with optional parameters to Google Analytics.
  Future<void> logEvent({
    required String name,
    Map<String, Object>? parameters,
  }) async {
    try {
      if (!isInitialized) {
        debugPrint('[Analytics] Firebase not initialized; skipping logEvent("$name").');
        return;
      }

      await _analytics?.logEvent(
        name: name,
        parameters: parameters,
      );
      debugPrint('[Analytics] Event logged: $name, parameters: $parameters');
    } catch (e) {
      debugPrint('[Analytics] Error logging event ($name): $e');
    }
  }

  /// Helper to map portfolio tab indices to screen names and log them.
  Future<void> logPortfolioTab(int index) async {
    final screenInfo = _tabScreenInfo(index);
    await logScreenView(
      screenName: screenInfo.screenName,
      screenClass: screenInfo.screenClass,
    );
  }

  static ({String screenName, String screenClass}) _tabScreenInfo(int index) {
    switch (index) {
      case 0:
        return (screenName: 'Home', screenClass: 'HomePage');
      case 1:
        return (screenName: 'Projects', screenClass: 'ProjectsPage');
      case 2:
        return (screenName: 'CV & Experience', screenClass: 'CVPage');
      case 3:
        return (screenName: 'Dev Diary', screenClass: 'DevDiaryPage');
      case 4:
        return (screenName: 'Contact', screenClass: 'ContactPage');
      default:
        return (screenName: 'Unknown Tab ($index)', screenClass: 'PortfolioShell');
    }
  }
}
