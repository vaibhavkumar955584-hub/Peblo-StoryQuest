import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/quiz_model.dart';
import 'quiz_state.dart';
import '../../story/application/story_notifier.dart';
import '../../progress/application/progress_notifier.dart';
import '../../../core/analytics/analytics_service.dart';

export 'quiz_state.dart';
export '../domain/quiz_model.dart';

class QuizNotifier extends StateNotifier<QuizState> {
  final StoryBundle? _bundle;
  final IAnalyticsService _analytics;
  final Ref _ref;
  bool _isFirstTry = true;

  QuizNotifier(this._bundle, this._analytics, this._ref) : super(const QuizState.hidden());

  void showQuiz() {
    if (_bundle == null) return;
    _isFirstTry = true;
    _analytics.trackEvent(AnalyticsEvents.quizShown);
    state = const QuizState.visible();
  }

  void hideQuiz() {
    state = const QuizState.hidden();
  }

  void selectOption(String option) {
    _analytics.trackEvent(AnalyticsEvents.quizAnswerSelected, properties: {'answer': option});
    state = QuizState.visible(selectedOption: option);
  }

  void submitAnswer(String selectedOption) {
    if (_bundle == null) return;
    final isCorrect = selectedOption == _bundle!.correctAnswer;
    
    _ref.read(progressProvider.notifier).recordAnswer(
      isCorrect: isCorrect, 
      isFirstTry: _isFirstTry
    );

    if (isCorrect) {
      _analytics.trackEvent(AnalyticsEvents.quizCorrect);
      _ref.read(progressProvider.notifier).completeStory(_bundle!.id, isFirstTry: _isFirstTry);
      state = const QuizState.answeredCorrect();
    } else {
      _isFirstTry = false;
      _analytics.trackEvent(AnalyticsEvents.quizIncorrect, properties: {'answer': selectedOption});
      state = QuizState.answeredIncorrect(selectedOption: selectedOption);
    }
  }
}

final quizNotifierProvider = StateNotifierProvider<QuizNotifier, QuizState>((ref) {
  final bundle = ref.watch(currentBundleProvider);
  final analytics = ref.watch(analyticsServiceProvider);
  return QuizNotifier(bundle, analytics, ref);
});
