import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:confetti/confetti.dart';
import 'package:go_router/go_router.dart';
import '../application/quiz_notifier.dart';
import '../../story/application/story_notifier.dart';
import '../../progress/application/progress_notifier.dart';
import '../../../core/theme/colors.dart';
import '../../../core/theme/text_styles.dart';

class QuizView extends ConsumerStatefulWidget {
  const QuizView({super.key});

  @override
  ConsumerState<QuizView> createState() => _QuizViewState();
}

class _QuizViewState extends ConsumerState<QuizView> {
  late ConfettiController _confettiController;
  int _shakeTrigger = 0;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void _onCorrectAnswer() {
    _confettiController.play();
    HapticFeedback.lightImpact();
  }

  void _onIncorrectAnswer() {
    HapticFeedback.heavyImpact();
    setState(() => _shakeTrigger++);
  }

  @override
  Widget build(BuildContext context) {
    final quizState = ref.watch(quizNotifierProvider);
    final bundle = ref.watch(currentBundleProvider);
    final storiesAsync = ref.watch(storiesProvider);
    final storyIndex = ref.watch(storyIndexProvider);

    if (bundle == null) return const SizedBox.shrink();

    ref.listen<QuizState>(quizNotifierProvider, (prev, current) {
      current.maybeWhen(
        answeredCorrect: () => _onCorrectAnswer(),
        answeredIncorrect: (_) => _onIncorrectAnswer(),
        orElse: () {},
      );
    });

    final totalStories = storiesAsync.maybeWhen(
      data: (s) => s.length,
      orElse: () => 1,
    );
    final bool isLastStory = storyIndex == totalStories - 1;

    return quizState.maybeWhen(
      hidden: () => const SizedBox.shrink(),
      orElse: () {
        final isCorrect = quizState is QuizAnsweredCorrect;
        final isIncorrect = quizState is QuizAnsweredIncorrect;
        final String? selectedOption = quizState.maybeWhen(
          visible: (selected) => selected,
          answeredIncorrect: (selected) => selected,
          orElse: () => null,
        );

        return Stack(
          alignment: Alignment.topCenter,
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(36)),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20, offset: Offset(0, -5))],
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)))),
                    const SizedBox(height: 24),
                    Text(bundle.quizQuestion, style: PipTextStyles.questionText, textAlign: TextAlign.center),
                    const SizedBox(height: 24),
                    
                    // Options List
                    AnimatedContainer(
                      duration: 300.ms,
                      key: ValueKey(_shakeTrigger),
                      child: Column(
                        children: bundle.quizOptions.map((opt) => _buildOptionCard(opt, selectedOption, quizState, bundle)).toList(),
                      ).animate(target: isIncorrect ? 1 : 0).shake(hz: 8, offset: const Offset(6, 0)),
                    ),

                    const SizedBox(height: 24),

                    if (!isCorrect)
                      ElevatedButton(
                        onPressed: selectedOption == null ? null : () => ref.read(quizNotifierProvider.notifier).submitAnswer(selectedOption),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: PipColors.orange,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          elevation: selectedOption == null ? 0 : 6,
                        ),
                        child: Text(isIncorrect ? "Try Again" : "Check Answer", style: PipTextStyles.ctaButton),
                      ),
                  ],
                ),
              ),
            ),
            
            ConfettiWidget(confettiController: _confettiController, blastDirectionality: BlastDirectionality.explosive, colors: const [PipColors.yellow, PipColors.purple, PipColors.blue]),
            
            if (isCorrect) _buildEnhancedSessionSummary(context, isLastStory, bundle, !isIncorrect),
          ],
        );
      },
    );
  }

  Widget _buildOptionCard(String option, String? selectedOption, QuizState state, StoryBundle bundle) {
    final isSelected = selectedOption == option;
    final isWrong = state is QuizAnsweredIncorrect && isSelected;
    
    Color borderColor = isSelected ? (isWrong ? PipColors.error : PipColors.purple) : Colors.grey[200]!;
    Color bgColor = isSelected ? (isWrong ? PipColors.error.withValues(alpha: 0.05) : PipColors.purple.withValues(alpha: 0.05)) : Colors.white;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: bgColor,
        shape: RoundedRectangleBorder(side: BorderSide(color: borderColor, width: isSelected ? 3 : 2), borderRadius: BorderRadius.circular(20)),
        child: InkWell(
          onTap: state is QuizAnsweredCorrect ? null : () => ref.read(quizNotifierProvider.notifier).selectOption(option),
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 32, height: 32,
                  decoration: BoxDecoration(color: isSelected ? (isWrong ? PipColors.error : PipColors.purple) : Colors.grey[100], shape: BoxShape.circle),
                  child: Center(child: Text(String.fromCharCode(65 + bundle.quizOptions.indexOf(option)), style: TextStyle(fontWeight: FontWeight.w900, color: isSelected ? Colors.white : Colors.black54))),
                ),
                const SizedBox(width: 16),
                Expanded(child: Text(option, style: PipTextStyles.optionText)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEnhancedSessionSummary(BuildContext context, bool isLastStory, StoryBundle bundle, bool wasFirstTry) {
    final progress = ref.watch(progressProvider);
    final stars = wasFirstTry ? 3 : 2;

    return Container(
      color: Colors.black.withValues(alpha: 0.8),
      width: double.infinity,
      height: 1000,
      child: Center(
        child: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.all(24),
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(40)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("Adventure Complete!", style: TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.w900)),
                const SizedBox(height: 8),
                Text(bundle.title, style: PipTextStyles.storyTitle.copyWith(fontSize: 28), textAlign: TextAlign.center),
                const SizedBox(height: 24),
                
                // Stars
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (i) => Icon(
                    Icons.star_rounded,
                    size: 60,
                    color: i < stars ? Colors.orange : Colors.grey[200],
                  ).animate(delay: (i * 200).ms).scale(duration: 400.ms, curve: Curves.bounceOut)),
                ),

                const SizedBox(height: 32),
                
                // XP Gains
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(color: PipColors.purple.withOpacity(0.05), borderRadius: BorderRadius.circular(24)),
                  child: Column(
                    children: [
                      _buildSummaryRow("Correct Answer", "+10 XP"),
                      if (wasFirstTry) _buildSummaryRow("First Try Bonus", "+15 XP"),
                      _buildSummaryRow("Story Completion", "+25 XP"),
                      if (wasFirstTry) _buildSummaryRow("Perfect Score Bonus", "+50 XP"),
                      const Divider(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Total Earned", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
                          Text("+${wasFirstTry ? 100 : 35} XP", style: const TextStyle(fontWeight: FontWeight.w900, color: PipColors.purple, fontSize: 22)),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        if (isLastStory) {
                          ref.read(storyIndexProvider.notifier).state = 0;
                          context.pop();
                        } else {
                          ref.read(storyIndexProvider.notifier).update((s) => s + 1);
                          ref.read(storyNotifierProvider.notifier).stopStory();
                          ref.read(quizNotifierProvider.notifier).hideQuiz();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: PipColors.purple, 
                        foregroundColor: Colors.white, 
                        padding: const EdgeInsets.symmetric(vertical: 20), 
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                        elevation: 8,
                        shadowColor: PipColors.purple.withOpacity(0.4),
                      ),
                      child: Text(isLastStory ? "Back to World Map" : "Next Level Unlocked! 🚀", style: PipTextStyles.ctaButton.copyWith(fontSize: 18)),
                    ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(begin: const Offset(1, 1), end: const Offset(1.03, 1.03), duration: 1.seconds),
                    
                    const SizedBox(height: 16),
                    
                    TextButton(
                      onPressed: () {
                         ref.read(storyNotifierProvider.notifier).stopStory();
                         ref.read(quizNotifierProvider.notifier).hideQuiz();
                      },
                      child: const Text("Replay This Level", style: TextStyle(color: PipColors.purple, fontWeight: FontWeight.w900)),
                    ),
                  ],
                ),
              ],
            ),
          ).animate().scale(duration: 500.ms, curve: Curves.elasticOut),
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black54, fontSize: 13)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w900, color: PipColors.success, fontSize: 13)),
        ],
      ),
    );
  }
}
