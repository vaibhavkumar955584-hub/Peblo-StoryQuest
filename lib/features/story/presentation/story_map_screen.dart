import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../application/story_notifier.dart';
import '../../progress/application/progress_notifier.dart';
import '../../progress/domain/user_progress.dart';
import '../../../core/theme/colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/widgets/pip_robot_character.dart';
import '../../../core/widgets/buddy_speech_bubble.dart';

class StoryMapScreen extends ConsumerWidget {
  const StoryMapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final storiesAsync = ref.watch(storiesProvider);
    final progress = ref.watch(progressProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFFFFDF5),
      body: Stack(
        children: [
          // 1. Background Decor (Particles)
          ..._buildBackgroundDecor(),

          // 2. Scrollable Map Layer
          storiesAsync.when(
            data: (stories) => _buildMapContent(context, ref, stories, progress),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, s) => Center(child: Text('Error: $e')),
          ),

          // 2. Persistent Top Header
          _buildFloatingHeader(context, progress),
          
          // 3. User Dashboard Button (Bottom Right)
          Positioned(
            bottom: 30,
            right: 24,
            child: FloatingActionButton.large(
              onPressed: () => context.push('/dashboard'),
              backgroundColor: PipColors.purple,
              child: const Icon(Icons.person_rounded, color: Colors.white, size: 40),
            ).animate().scale(delay: 1.seconds, curve: Curves.elasticOut),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildBackgroundDecor() {
    return [
      Positioned(top: 300, left: 40, child: _buildParticle(Icons.star_rounded, Colors.orangeAccent.withOpacity(0.2), 20)),
      Positioned(top: 500, right: 60, child: _buildParticle(Icons.favorite_rounded, Colors.redAccent.withOpacity(0.1), 15)),
      Positioned(top: 800, left: 80, child: _buildParticle(Icons.bubble_chart_rounded, Colors.blueAccent.withOpacity(0.15), 25)),
      Positioned(top: 1000, right: 30, child: _buildParticle(Icons.auto_awesome_rounded, Colors.purpleAccent.withOpacity(0.2), 18)),
    ];
  }

  Widget _buildParticle(IconData icon, Color color, double size) {
    return Icon(icon, color: color, size: size)
        .animate(onPlay: (c) => c.repeat(reverse: true))
        .moveY(begin: 0, end: -30, duration: 3.seconds, curve: Curves.easeInOut)
        .scale(begin: const Offset(1, 1), end: const Offset(1.2, 1.2), duration: 2.seconds);
  }

  Widget _buildMapContent(BuildContext context, WidgetRef ref, List<StoryBundle> stories, UserProgress progress) {
    // Reverse the list to have Level 1 at the bottom, growing upwards
    final reversedStories = stories.toList(); // stories are 1 to 50

    return ListView.builder(
      padding: const EdgeInsets.only(top: 240, bottom: 120), // Leave space for header and FAB
      reverse: true, // Level 1 at the bottom
      itemCount: reversedStories.length,
      itemBuilder: (context, index) {
        final story = reversedStories[index];
        final isCompleted = progress.completedStoryIds.contains(story.id);
        final isUnlocked = index == 0 || progress.completedStoryIds.contains(reversedStories[index - 1].id);
        final isCurrent = isUnlocked && !isCompleted;
        final stars = progress.storyStars[story.id] ?? 0;
        
        // Winding horizontal position: 0 -> center, 1 -> right, 2 -> center, 3 -> left
        double xPos = 0;
        if (index % 4 == 1) xPos = 0.6;
        if (index % 4 == 3) xPos = -0.6;

        return Column(
          children: [
            // Level Node
            Align(
              alignment: Alignment(xPos, 0),
              child: _buildLevelNode(context, ref, story, isCompleted, isUnlocked, isCurrent, stars),
            ),
            
            // Path Connector to next level
            if (index < reversedStories.length - 1)
              _buildWindingConnector(index, isCompleted),
          ],
        );
      },
    );
  }

  Widget _buildLevelNode(BuildContext context, WidgetRef ref, StoryBundle story, bool isCompleted, bool isUnlocked, bool isCurrent, int stars) {
    return RepaintBoundary(
      child: GestureDetector(
        onTap: !isUnlocked ? null : () {
          ref.read(storyIndexProvider.notifier).state = story.levelNumber - 1;
          context.push('/story');
        },
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                // Pulse for current level
                if (isCurrent)
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(story.color).withOpacity(0.3),
                    ),
                  ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(begin: const Offset(1, 1), end: const Offset(1.3, 1.3), duration: 800.ms),

                // Main Level Button
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: isUnlocked 
                      ? LinearGradient(colors: [Color(story.color), Color(story.color).withOpacity(0.8)], begin: Alignment.topLeft)
                      : LinearGradient(colors: [Colors.grey[400]!, Colors.grey[300]!]),
                    border: Border.all(color: Colors.white, width: 4),
                    boxShadow: [
                      BoxShadow(
                        color: (isUnlocked ? Color(story.color) : Colors.black).withOpacity(0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      )
                    ],
                  ),
                  child: Center(
                    child: isUnlocked 
                      ? Text(story.icon, style: const TextStyle(fontSize: 34))
                      : const Icon(Icons.lock_rounded, color: Colors.white, size: 30),
                  ),
                ),

                // Stars display for completed levels
                if (isCompleted)
                  Positioned(
                    top: -20,
                    child: Row(
                      children: List.generate(3, (i) => Icon(
                        Icons.star_rounded,
                        size: 24,
                        color: i < stars ? Colors.orange : Colors.grey[300],
                      )),
                    ),
                  ),

                // Level Number
                Positioned(
                  bottom: -8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: isUnlocked ? Color(story.color) : Colors.grey, width: 2),
                    ),
                    child: Text(
                      "${story.levelNumber}",
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        color: isUnlocked ? Color(story.color) : Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              isUnlocked ? story.title : "Locked",
              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: isUnlocked ? PipColors.textDark : Colors.grey,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWindingConnector(int index, bool isCompleted) {
    final mod = index % 4;
    double startX = 0.5;
    double endX = 0.5;
    
    // 0(Center) -> 1(Right)
    if (mod == 0) { startX = 0.5; endX = 0.8; }
    // 1(Right) -> 2(Center)
    else if (mod == 1) { startX = 0.8; endX = 0.5; }
    // 2(Center) -> 3(Left)
    else if (mod == 2) { startX = 0.5; endX = 0.2; }
    // 3(Left) -> 4(Center)
    else if (mod == 3) { startX = 0.2; endX = 0.5; }

    return Container(
      height: 80,
      width: double.infinity,
      child: CustomPaint(
        painter: _GamePathPainter(startX: startX, endX: endX, isCompleted: isCompleted),
      ),
    );
  }

  Widget _buildFloatingHeader(BuildContext context, UserProgress progress) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(bottom: Radius.circular(40)),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 20, offset: const Offset(0, 10)),
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                // User Avatar Area
                Container(
                  width: 64,
                  height: 64,
                  decoration: const BoxDecoration(color: Color(0xFFF0F2FF), shape: BoxShape.circle),
                  child: const Center(child: Text("👦", style: TextStyle(fontSize: 32))),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Level ${progress.levelNumber} · ${progress.playerRank}", 
                        style: const TextStyle(fontWeight: FontWeight.w800, color: Colors.grey, fontSize: 13)),
                      Text("Explorer Name", style: PipTextStyles.storyTitle.copyWith(fontSize: 22)),
                    ],
                  ),
                ),
                // Streak info
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(color: PipColors.orange.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                  child: Row(
                    children: [
                      const Text("🔥", style: TextStyle(fontSize: 18)),
                      const SizedBox(width: 4),
                      Text("${progress.currentStreak}", style: const TextStyle(fontWeight: FontWeight.w900, color: PipColors.orange)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            
            // Pip Buddy + Speech
            Row(
              children: [
                const SizedBox(
                  width: 85,
                  height: 85,
                  child: PipRobotCharacter(expression: PipExpression.idle),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: BuddySpeechBubble(
                    arrowPosition: SpeechArrowPosition.left,
                    text: _getPipMessage(progress),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 20),
            
            // XP Progress Bar
            _buildAnimatedXPBar(progress),
          ],
        ),
      ),
    );
  }

  String _getPipMessage(UserProgress progress) {
    if (progress.totalXp == 0) return "Hi! Tap Level 1 to start our adventure!";
    if (progress.accuracy >= 90) return "You're a super reader! 85% Accuracy!";
    if (progress.currentStreak > 0) return "You're on a ${progress.currentStreak} day streak! 🔥";
    return "One more story to level up!";
  }

  Widget _buildAnimatedXPBar(UserProgress progress) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("${progress.totalXp} XP Collected", style: const TextStyle(fontWeight: FontWeight.w900, color: PipColors.purple, fontSize: 12)),
            Text("${progress.xpToNextRank} XP to Rank Up", style: const TextStyle(fontWeight: FontWeight.w800, color: Colors.grey, fontSize: 11)),
          ],
        ),
        const SizedBox(height: 8),
        Stack(
          children: [
            Container(
              height: 16,
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(8)),
            ),
            FractionallySizedBox(
              widthFactor: progress.levelProgress,
              child: Container(
                height: 16,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [PipColors.purple, PipColors.blue]),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [BoxShadow(color: PipColors.purple.withOpacity(0.3), blurRadius: 8)],
                ),
              ).animate().shimmer(duration: 2.seconds),
            ),
          ],
        ),
      ],
    );
  }
}

class _GamePathPainter extends CustomPainter {
  final double startX;
  final double endX;
  final bool isCompleted;

  _GamePathPainter({required this.startX, required this.endX, required this.isCompleted});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = isCompleted ? PipColors.purple.withOpacity(0.5) : Colors.grey[300]!
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    final path = Path();
    path.moveTo(size.width * startX, 0);
    path.quadraticBezierTo(size.width * 0.5, size.height * 0.5, size.width * endX, size.height);

    canvas.drawPath(path, paint);

    // Dotted decoration along path
    final dashPaint = Paint()..color = Colors.white.withOpacity(0.8);
    final metrics = path.computeMetrics();
    for (var metric in metrics) {
      for (double i = 0; i < metric.length; i += 15) {
        canvas.drawCircle(metric.getTangentForOffset(i)!.position, 2, dashPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
