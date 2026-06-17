import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../application/story_notifier.dart';
import '../../quiz/application/quiz_notifier.dart';
import '../../quiz/presentation/quiz_view.dart';
import '../../../core/theme/colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/widgets/pip_robot_character.dart';
import '../../../core/widgets/buddy_speech_bubble.dart';
import '../../../core/widgets/adventure_progress_bar.dart';

class StoryScreen extends ConsumerStatefulWidget {
  const StoryScreen({super.key});

  @override
  ConsumerState<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends ConsumerState<StoryScreen> {
  @override
  Widget build(BuildContext context) {
    final storyState = ref.watch(storyNotifierProvider);
    final quizState = ref.watch(quizNotifierProvider);
    final bundle = ref.watch(currentBundleProvider);
    final storiesAsync = ref.watch(storiesProvider);
    final storyIndex = ref.watch(storyIndexProvider);

    // Auto-reveal quiz
    ref.listen<StoryState>(storyNotifierProvider, (previous, current) {
      if (current is StoryCompleted) {
        ref.read(quizNotifierProvider.notifier).showQuiz();
      }
    });

    if (bundle == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    PipExpression getPipExpression() {
      return storyState.when(
        initial: () => PipExpression.idle,
        preparing: (_) => PipExpression.thinking,
        playing: () => PipExpression.reading,
        completed: () => quizState.maybeWhen(
          answeredCorrect: () => PipExpression.correct,
          answeredIncorrect: (_) => PipExpression.incorrect,
          orElse: () => PipExpression.idle,
        ),
        error: (_) => PipExpression.incorrect,
      );
    }

    final bool isQuizVisible = quizState.maybeWhen(
      hidden: () => false,
      orElse: () => true,
    );

    final totalStories = storiesAsync.maybeWhen(
      data: (s) => s.length,
      orElse: () => 1,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(bundle.title, style: PipTextStyles.storyTitle.copyWith(fontSize: 18)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: PipColors.purple),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.dashboard_rounded, color: PipColors.purple),
            onPressed: () => context.push('/dashboard'),
          ),
        ],
      ),
      body: Stack(
        children: [
          // Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: PipColors.backgroundGradient,
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // Top Progress Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  child: AdventureProgressBar(
                    current: storyIndex + 1,
                    total: totalStories,
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        const SizedBox(height: 10),
                        
                        // Pip Character
                        PipRobotCharacter(expression: getPipExpression()),
                        
                        const SizedBox(height: 16),

                        // Speech Bubble
                        BuddySpeechBubble(
                          text: storyState.maybeWhen(
                            preparing: (msg) => msg,
                            playing: () => "Listen carefully to the story!",
                            completed: () => "I need your help with a quiz!",
                            error: (_) => "Oops! Something went wrong...",
                            orElse: () => bundle.buddyWelcomeText,
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Story Card
                        _buildStoryCard(storyState, bundle),
                        
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),

                // CTA Button
                if (!isQuizVisible)
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: _buildCTAButton(storyState, bundle),
                  ),
              ],
            ),
          ),

          // Quiz View
          AnimatedSlide(
            offset: isQuizVisible ? Offset.zero : const Offset(0, 1),
            duration: 600.ms,
            curve: Curves.fastOutSlowIn,
            child: const Align(
              alignment: Alignment.bottomCenter,
              child: QuizView(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoryCard(StoryState state, StoryBundle bundle) {
    final bool showContent = state is StoryPlaying || state is StoryCompleted;

    return RepaintBoundary(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(32),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          children: [
            if (!showContent)
               const Icon(Icons.auto_stories, size: 64, color: PipColors.blue)
                   .animate(onPlay: (c) => c.repeat(reverse: true))
                   .scale(duration: 1.seconds),
            
            if (!showContent && state is! StoryPreparing) ...[
              const SizedBox(height: 16),
              Text(bundle.title, style: PipTextStyles.storyTitle, textAlign: TextAlign.center),
            ],

            if (state is StoryPreparing) ...[
              const SizedBox(height: 24),
              const CircularProgressIndicator(color: PipColors.purple),
            ],

            if (showContent) ...[
              Text(bundle.title, style: PipTextStyles.storyTitle),
              const Divider(height: 32),
              // Typewriter effect for content
              Text(bundle.storyText, style: PipTextStyles.storyContent)
                  .animate()
                  .fadeIn(duration: 600.ms)
                  .slideY(begin: 0.1, end: 0),
            ],
          ],
        ),
      ).animate(target: (state is StoryInitial || state is StoryPreparing) ? 0 : 1)
       .fade(duration: 400.ms)
       .scale(duration: 400.ms, curve: Curves.easeOutBack),
    );
  }

  Widget _buildCTAButton(StoryState state, StoryBundle bundle) {
    final bool isActionable = state is StoryInitial || state is StoryError;
    
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: !isActionable ? null : () => ref.read(storyNotifierProvider.notifier).readStory(bundle),
        style: ElevatedButton.styleFrom(
          backgroundColor: PipColors.yellow,
          foregroundColor: PipColors.textDark,
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          elevation: 8,
          shadowColor: PipColors.yellow.withOpacity(0.4),
        ),
        child: Text(
          state is StoryError ? "Try Again" : "Read Me A Story",
          style: PipTextStyles.ctaButton,
        ),
      ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(begin: const Offset(1, 1), end: const Offset(1.02, 1.02), duration: 1500.ms),
    );
  }
}
