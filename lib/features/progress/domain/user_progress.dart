import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_progress.freezed.dart';
part 'user_progress.g.dart';

@freezed
class UserProgress with _$UserProgress {
  const UserProgress._();

  const factory UserProgress({
    @Default(0) int totalXp,
    @Default(0) int storiesCompleted,
    @Default(0) int questionsAttempted,
    @Default(0) int correctAnswers,
    @Default(0) int wrongAnswers,
    @Default(0) int currentStreak,
    @Default(0) int bestStreak,
    @Default([]) List<String> unlockedBadges,
    @Default([]) List<String> completedStoryIds,
    @Default([]) List<String> collectedItems,
    @Default({}) Map<String, int> storyStars, // storyId -> stars (1-3)
  }) = _UserProgress;

  factory UserProgress.fromJson(Map<String, dynamic> json) => _$UserProgressFromJson(json);

  double get accuracy => questionsAttempted == 0 ? 0 : (correctAnswers / questionsAttempted) * 100;

  String get playerRank {
    if (totalXp < 100) return "Rookie Reader";
    if (totalXp < 250) return "Explorer";
    if (totalXp < 500) return "Adventurer";
    if (totalXp < 1000) return "Story Hero";
    if (totalXp < 2000) return "Knowledge Knight";
    if (totalXp < 3500) return "Story Master";
    if (totalXp < 5000) return "Learning Wizard";
    if (totalXp < 7500) return "Adventure Champion";
    if (totalXp < 10000) return "Wisdom Guardian";
    return "Peblo Legend";
  }

  int get levelNumber {
    // Every 500 XP is a "meta level" or just use stories completed as levels
    return storiesCompleted + 1;
  }

  int get totalStars => storyStars.values.fold(0, (sum, stars) => sum + stars);

  double get levelProgress {
    // Progress within current XP bracket for rank
    int currentBracketStart = 0;
    int nextBracketStart = 100;

    if (totalXp < 100) { currentBracketStart = 0; nextBracketStart = 100; }
    else if (totalXp < 250) { currentBracketStart = 100; nextBracketStart = 250; }
    else if (totalXp < 500) { currentBracketStart = 250; nextBracketStart = 500; }
    else if (totalXp < 1000) { currentBracketStart = 500; nextBracketStart = 1000; }
    else if (totalXp < 2000) { currentBracketStart = 1000; nextBracketStart = 2000; }
    else if (totalXp < 3500) { currentBracketStart = 2000; nextBracketStart = 3500; }
    else if (totalXp < 5000) { currentBracketStart = 3500; nextBracketStart = 5000; }
    else if (totalXp < 7500) { currentBracketStart = 5000; nextBracketStart = 7500; }
    else if (totalXp < 10000) { currentBracketStart = 7500; nextBracketStart = 10000; }
    else { return 1.0; }

    return (totalXp - currentBracketStart) / (nextBracketStart - currentBracketStart);
  }

  int get xpToNextRank {
    if (totalXp < 100) return 100 - totalXp;
    if (totalXp < 250) return 250 - totalXp;
    if (totalXp < 500) return 500 - totalXp;
    if (totalXp < 1000) return 1000 - totalXp;
    if (totalXp < 2000) return 2000 - totalXp;
    if (totalXp < 3500) return 3500 - totalXp;
    if (totalXp < 5000) return 5000 - totalXp;
    if (totalXp < 7500) return 7500 - totalXp;
    if (totalXp < 10000) return 10000 - totalXp;
    return 0;
  }
}
