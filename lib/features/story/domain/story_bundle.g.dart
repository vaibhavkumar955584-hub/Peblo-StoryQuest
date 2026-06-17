// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'story_bundle.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StoryBundleImpl _$$StoryBundleImplFromJson(Map<String, dynamic> json) =>
    _$StoryBundleImpl(
      id: json['id'] as String,
      levelNumber: (json['levelNumber'] as num).toInt(),
      title: json['title'] as String,
      storyText: json['storyText'] as String,
      quizQuestion: json['quizQuestion'] as String,
      quizOptions: (json['quizOptions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      correctAnswer: json['correctAnswer'] as String,
      buddyWelcomeText: json['buddyWelcomeText'] as String? ??
          "Hi Explorer! Ready for a story?",
      collectible: json['collectible'] as String? ?? "",
      icon: json['icon'] as String? ?? "📖",
      color: (json['color'] as num?)?.toInt() ?? 0xFF8A56EC,
      type: $enumDecodeNullable(_$LevelTypeEnumMap, json['type']) ??
          LevelType.normal,
      worldName: json['worldName'] as String? ?? "Forest World",
    );

Map<String, dynamic> _$$StoryBundleImplToJson(_$StoryBundleImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'levelNumber': instance.levelNumber,
      'title': instance.title,
      'storyText': instance.storyText,
      'quizQuestion': instance.quizQuestion,
      'quizOptions': instance.quizOptions,
      'correctAnswer': instance.correctAnswer,
      'buddyWelcomeText': instance.buddyWelcomeText,
      'collectible': instance.collectible,
      'icon': instance.icon,
      'color': instance.color,
      'type': _$LevelTypeEnumMap[instance.type]!,
      'worldName': instance.worldName,
    };

const _$LevelTypeEnumMap = {
  LevelType.normal: 'normal',
  LevelType.boss: 'boss',
  LevelType.treasure: 'treasure',
};
