import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../application/progress_notifier.dart';
import '../../../core/theme/colors.dart';
import '../../../core/theme/text_styles.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(progressProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Learning Journey', style: PipTextStyles.storyTitle),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: PipColors.purple),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFFDF5), Color(0xFFFFF4D6)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildRankCard(progress),
              const SizedBox(height: 24),
              _buildStatsGrid(progress),
              const SizedBox(height: 24),
              _buildAchievementsSection(progress),
              const SizedBox(height: 32),
              _buildResetButton(context, ref),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRankCard(dynamic progress) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 25, offset: const Offset(0, 10))],
      ),
      child: Column(
        children: [
          Container(
            width: 100, height: 100,
            decoration: const BoxDecoration(color: Color(0xFFF0F2FF), shape: BoxShape.circle),
            child: const Center(child: Text("👦", style: TextStyle(fontSize: 50))),
          ),
          const SizedBox(height: 20),
          Text(progress.playerRank, style: PipTextStyles.buddyWelcome.copyWith(fontSize: 28)),
          const SizedBox(height: 8),
          Text("${progress.totalXp} Total XP", style: const TextStyle(fontWeight: FontWeight.w900, color: PipColors.purple, fontSize: 18)),
          const SizedBox(height: 32),
          
          Stack(
            children: [
              Container(
                height: 24,
                decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(12)),
              ),
              FractionallySizedBox(
                widthFactor: progress.levelProgress,
                child: Container(
                  height: 24,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [PipColors.purple, PipColors.blue]),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [BoxShadow(color: PipColors.purple.withOpacity(0.3), blurRadius: 10)]
                  ),
                ).animate().shimmer(duration: 2.seconds),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text("${progress.xpToNextRank} XP until your next Rank!", style: const TextStyle(color: Colors.grey, fontSize: 13, fontWeight: FontWeight.bold)),
        ],
      ),
    ).animate().scale(duration: 500.ms, curve: Curves.easeOutBack);
  }

  Widget _buildStatsGrid(dynamic progress) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 20,
      crossAxisSpacing: 20,
      childAspectRatio: 1.1,
      children: [
        _buildStatTile("Stories Done", progress.storiesCompleted.toString(), Icons.auto_stories, PipColors.blue),
        _buildStatTile("Total Stars", "⭐ ${progress.totalStars}", Icons.star_rounded, Colors.orange),
        _buildStatTile("Accuracy", "${progress.accuracy.toInt()}%", Icons.ads_click, PipColors.success),
        _buildStatTile("Day Streak", progress.currentStreak.toString(), Icons.local_fire_department, PipColors.orange),
      ],
    );
  }

  Widget _buildStatTile(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white, 
        borderRadius: BorderRadius.circular(32),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 5))]
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 10),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 24)),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.w700)),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _buildAchievementsSection(dynamic progress) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0),
          child: Text("Adventure Badges", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 22)),
        ),
        const SizedBox(height: 20),
        if (progress.unlockedBadges.isEmpty)
           Container(
             padding: const EdgeInsets.all(32),
             decoration: BoxDecoration(color: Colors.white.withOpacity(0.5), borderRadius: BorderRadius.circular(32)),
             child: const Center(child: Text("Finish levels to earn magical badges!", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold))),
           )
        else
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: progress.unlockedBadges.map<Widget>((badge) => _buildBadgeChip(badge)).toList(),
          ),
      ],
    );
  }

  Widget _buildBadgeChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: PipColors.yellow, width: 3),
        boxShadow: [BoxShadow(color: PipColors.yellow.withOpacity(0.1), blurRadius: 8)]
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.stars, color: PipColors.yellow, size: 24),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
        ],
      ),
    ).animate().scale(duration: 400.ms, curve: Curves.elasticOut);
  }

  Widget _buildResetButton(BuildContext context, WidgetRef ref) {
    return TextButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            title: const Text("Start Over?"),
            content: const Text("This will reset your rank, XP, and all levels. Ready for a new journey?"),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context), child: const Text("No, Keep Going")),
              TextButton(
                onPressed: () {
                  ref.read(progressProvider.notifier).restartJourney();
                  Navigator.pop(context);
                }, 
                child: const Text("Yes, Reset", style: TextStyle(color: PipColors.error))
              ),
            ],
          )
        );
      },
      child: const Text("Reset Adventure Progress", style: TextStyle(color: Colors.grey, fontSize: 13, fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
    );
  }
}
