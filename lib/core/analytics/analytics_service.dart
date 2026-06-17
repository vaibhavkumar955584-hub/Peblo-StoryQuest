import 'package:flutter/foundation.dart';

/// Abstraction for Analytics to allow easy swapping of providers (Firebase, Mixpanel, etc.)
abstract class IAnalyticsService {
  void trackEvent(String name, {Map<String, dynamic>? properties});
}

class AnalyticsService implements IAnalyticsService {
  @override
  void trackEvent(String name, {Map<String, dynamic>? properties}) {
    // In a real production app, this would call FirebaseAnalytics.instance.logEvent
    debugPrint('📊 [Analytics]: $name | Properties: $properties');
  }
}

// Event names as constants to avoid typos
class AnalyticsEvents {
  static const String storyStarted = 'story_started';
  static const String storyCompleted = 'story_completed';
  static const String quizShown = 'quiz_shown';
  static const String quizAnswerSelected = 'quiz_answer_selected';
  static const String quizCorrect = 'quiz_correct';
  static const String quizIncorrect = 'quiz_incorrect';
  static const String sessionDuration = 'session_duration';
  static const String retryClicked = 'retry_clicked';
}
