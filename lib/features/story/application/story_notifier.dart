import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/services/tts_service.dart';
import '../../../core/analytics/analytics_service.dart';
import '../domain/story_bundle.dart';
import '../domain/repositories/story_repository.dart';
import '../data/repositories/local_story_repository.dart';
import 'story_state.dart';

export 'story_state.dart';
export '../domain/story_bundle.dart';

// Repository provider
final storyRepositoryProvider = Provider<IStoryRepository>((ref) => LocalStoryRepository());

// Provider for all stories
final storiesProvider = FutureProvider<List<StoryBundle>>((ref) async {
  final repo = ref.watch(storyRepositoryProvider);
  return repo.getStories();
});

// Provider for tracking the current story index
final storyIndexProvider = StateProvider<int>((ref) => 0);

// Provider for the current StoryBundle
final currentBundleProvider = Provider<StoryBundle?>((ref) {
  final storiesAsync = ref.watch(storiesProvider);
  final index = ref.watch(storyIndexProvider);
  
  return storiesAsync.when(
    data: (stories) => stories.isEmpty ? null : stories[index % stories.length],
    loading: () => null,
    error: (_, __) => null,
  );
});

// Analytics provider
final analyticsServiceProvider = Provider<IAnalyticsService>((ref) => AnalyticsService());

// Provider for TTS service
final ttsServiceProvider = Provider<TtsService>((ref) {
  final service = TtsService();
  ref.onDispose(() => service.dispose());
  return service;
});

class StoryNotifier extends StateNotifier<StoryState> {
  final TtsService _ttsService;
  final IAnalyticsService _analytics;

  StoryNotifier(this._ttsService, this._analytics) : super(const StoryState.initial()) {
    _ttsService.onStart = () => state = const StoryState.playing();
    _ttsService.onComplete = () => state = const StoryState.completed();
    _ttsService.onError = (errorMsg) => state = StoryState.error(errorMessage: errorMsg);
  }

  final List<String> _prepMessages = [
    "🤖 Pip is warming up his robot voice...",
    "⚙️ Polishing story gears...",
    "📖 Opening the adventure book...",
    "✨ Gathering magic moon dust...",
  ];

  Future<void> readStory(StoryBundle bundle) async {
    _analytics.trackEvent(AnalyticsEvents.storyStarted, properties: {
      'id': bundle.id,
      'title': bundle.title
    });
    
    // Preparation Phase
    state = StoryState.preparing(message: _prepMessages[Random().nextInt(_prepMessages.length)]);
    await Future.delayed(const Duration(milliseconds: 2000));
    
    final success = await _ttsService.speak(bundle.storyText);
    if (!success) {
      state = const StoryState.error(errorMessage: "Pip's voice box is a bit tickly. Let's try again!");
    }
  }

  Future<void> stopStory() async {
    await _ttsService.stop();
    state = const StoryState.initial();
  }

  Future<void> retryStory(StoryBundle bundle) async {
    _analytics.trackEvent(AnalyticsEvents.retryClicked);
    await readStory(bundle);
  }
}

final storyNotifierProvider = StateNotifierProvider<StoryNotifier, StoryState>((ref) {
  final ttsService = ref.watch(ttsServiceProvider);
  final analytics = ref.watch(analyticsServiceProvider);
  return StoryNotifier(ttsService, analytics);
});
