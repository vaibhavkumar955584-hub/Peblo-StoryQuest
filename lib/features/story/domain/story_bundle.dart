import 'package:freezed_annotation/freezed_annotation.dart';

part 'story_bundle.freezed.dart';
part 'story_bundle.g.dart';

enum LevelType { normal, boss, treasure }

@freezed
class StoryBundle with _$StoryBundle {
  const factory StoryBundle({
    required String id,
    required int levelNumber,
    required String title,
    required String storyText,
    required String quizQuestion,
    required List<String> quizOptions,
    required String correctAnswer,
    @Default("Hi Explorer! Ready for a story?") String buddyWelcomeText,
    @Default("") String collectible,
    @Default("📖") String icon,
    @Default(0xFF8A56EC) int color,
    @Default(LevelType.normal) LevelType type,
    @Default("Forest World") String worldName,
  }) = _StoryBundle;

  factory StoryBundle.fromJson(Map<String, dynamic> json) => _$StoryBundleFromJson(json);
}
