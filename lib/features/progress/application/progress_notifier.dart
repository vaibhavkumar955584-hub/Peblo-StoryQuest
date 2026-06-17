import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../domain/user_progress.dart';

class ProgressNotifier extends StateNotifier<UserProgress> {
  final Box _box;

  ProgressNotifier(this._box) : super(_loadInitialProgress(_box));

  static UserProgress _loadInitialProgress(Box box) {
    final data = box.get('data');
    if (data != null) {
      // Hive stores maps as Map<dynamic, dynamic>. 
      // We need to recursively convert them to Map<String, dynamic> for json_serializable.
      return UserProgress.fromJson(_deepConvertMap(data));
    }
    return const UserProgress();
  }

  static Map<String, dynamic> _deepConvertMap(dynamic data) {
    if (data is! Map) return {};
    return data.map((key, value) {
      final String stringKey = key.toString();
      if (value is Map) {
        return MapEntry(stringKey, _deepConvertMap(value));
      } else if (value is List) {
        return MapEntry(stringKey, value.map((e) => e is Map ? _deepConvertMap(e) : e).toList());
      }
      return MapEntry(stringKey, value);
    });
  }

  void recordAnswer({required bool isCorrect, required bool isFirstTry}) {
    int xpGain = 0;
    if (isCorrect) {
      xpGain = isFirstTry ? 10 : 5; // Base XP for answering correctly
    }

    state = state.copyWith(
      totalXp: state.totalXp + xpGain,
      questionsAttempted: state.questionsAttempted + 1,
      correctAnswers: state.correctAnswers + (isCorrect ? 1 : 0),
      wrongAnswers: state.wrongAnswers + (isCorrect ? 0 : 1),
    );
    _save();
  }

  void completeStory(String storyId, {required bool isFirstTry}) {
    final bool isAlreadyCompleted = state.completedStoryIds.contains(storyId);
    
    int stars = isFirstTry ? 3 : 2;
    int completionXp = isFirstTry ? 40 : 25; // 25 story + 15 first try bonus
    
    if (isFirstTry) {
      completionXp += 50; // Perfect Score Bonus
    }

    Map<String, int> newStars = Map.from(state.storyStars);
    if ((newStars[storyId] ?? 0) < stars) {
      newStars[storyId] = stars;
    }

    state = state.copyWith(
      totalXp: state.totalXp + (isAlreadyCompleted ? 5 : completionXp),
      storiesCompleted: isAlreadyCompleted ? state.storiesCompleted : state.storiesCompleted + 1,
      completedStoryIds: isAlreadyCompleted ? state.completedStoryIds : [...state.completedStoryIds, storyId],
      storyStars: newStars,
      currentStreak: isAlreadyCompleted ? state.currentStreak : state.currentStreak + 1,
      bestStreak: (state.currentStreak + 1) > state.bestStreak 
          ? state.currentStreak + 1 
          : state.bestStreak,
    );
    _save();
    _checkAchievements();
  }

  void _checkAchievements() {
    final newBadges = List<String>.from(state.unlockedBadges);
    bool changed = false;

    void addBadge(String badge) {
      if (!newBadges.contains(badge)) {
        newBadges.add(badge);
        changed = true;
      }
    }

    if (state.storiesCompleted >= 1) addBadge("First Story");
    if (state.storiesCompleted >= 10) addBadge("Story Explorer");
    if (state.correctAnswers >= 50) addBadge("Quiz Master");
    if (state.totalXp >= 1000) addBadge("1000 XP Earned");
    if (state.accuracy >= 95 && state.storiesCompleted >= 5) addBadge("Perfect Accuracy");
    if (state.bestStreak >= 7) addBadge("Weekly Legend");
    if (state.completedStoryIds.contains('5')) addBadge("Dragon Slayer");

    if (changed) {
      state = state.copyWith(unlockedBadges: newBadges);
      _save();
    }
  }

  void _save() {
    _box.put('data', state.toJson());
  }

  void restartJourney() {
    state = const UserProgress();
    _save();
  }
}

final progressProvider = StateNotifierProvider<ProgressNotifier, UserProgress>((ref) {
  final box = Hive.box('progress');
  return ProgressNotifier(box);
});
