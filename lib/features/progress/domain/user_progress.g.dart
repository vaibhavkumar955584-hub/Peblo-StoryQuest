// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_progress.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserProgressImpl _$$UserProgressImplFromJson(Map<String, dynamic> json) =>
    _$UserProgressImpl(
      totalXp: (json['totalXp'] as num?)?.toInt() ?? 0,
      storiesCompleted: (json['storiesCompleted'] as num?)?.toInt() ?? 0,
      questionsAttempted: (json['questionsAttempted'] as num?)?.toInt() ?? 0,
      correctAnswers: (json['correctAnswers'] as num?)?.toInt() ?? 0,
      wrongAnswers: (json['wrongAnswers'] as num?)?.toInt() ?? 0,
      currentStreak: (json['currentStreak'] as num?)?.toInt() ?? 0,
      bestStreak: (json['bestStreak'] as num?)?.toInt() ?? 0,
      unlockedBadges: (json['unlockedBadges'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      completedStoryIds: (json['completedStoryIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      collectedItems: (json['collectedItems'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      storyStars: (json['storyStars'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const {},
    );

Map<String, dynamic> _$$UserProgressImplToJson(_$UserProgressImpl instance) =>
    <String, dynamic>{
      'totalXp': instance.totalXp,
      'storiesCompleted': instance.storiesCompleted,
      'questionsAttempted': instance.questionsAttempted,
      'correctAnswers': instance.correctAnswers,
      'wrongAnswers': instance.wrongAnswers,
      'currentStreak': instance.currentStreak,
      'bestStreak': instance.bestStreak,
      'unlockedBadges': instance.unlockedBadges,
      'completedStoryIds': instance.completedStoryIds,
      'collectedItems': instance.collectedItems,
      'storyStars': instance.storyStars,
    };
