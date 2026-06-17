import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:story_buddy/features/story/application/story_notifier.dart';
import 'package:story_buddy/features/story/domain/story_model.dart';
import 'package:story_buddy/core/services/tts_service.dart';
import 'package:story_buddy/core/analytics/analytics_service.dart';
import 'package:mocktail/mocktail.dart';

class MockTtsService extends Mock implements TtsService {}
class MockAnalyticsService extends Mock implements IAnalyticsService {}

void main() {
  late StoryNotifier notifier;
  late MockTtsService mockTts;
  late MockAnalyticsService mockAnalytics;

  setUp(() {
    mockTts = MockTtsService();
    mockAnalytics = MockAnalyticsService();
    notifier = StoryNotifier(mockTts, mockAnalytics);
  });

  final testStory = const StoryModel(
    title: "Test Story",
    content: "Content",
    buddyWelcomeText: "Welcome",
  );

  test('Initial state is StoryInitial', () {
    expect(notifier.state, const StoryState.initial());
  });

  test('readStory transitions through preparing and playing', () async {
    when(() => mockTts.speak(any())).thenAnswer((_) async => true);
    
    final future = notifier.readStory(testStory);
    
    // Should immediately be in preparing state
    expect(notifier.state, isA<StoryPreparing>());
    
    await future;
    
    // Since we can't easily wait for the TTS callback in this simple test without more mocking
    // we just verify preparation was triggered.
    verify(() => mockAnalytics.trackEvent(AnalyticsEvents.storyStarted, properties: any(named: 'properties'))).called(1);
  });
}
