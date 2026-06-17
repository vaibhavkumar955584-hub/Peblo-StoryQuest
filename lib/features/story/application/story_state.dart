import 'package:freezed_annotation/freezed_annotation.dart';

part 'story_state.freezed.dart';

@freezed
sealed class StoryState with _$StoryState {
  const factory StoryState.initial() = StoryInitial;
  const factory StoryState.preparing({required String message}) = StoryPreparing;
  const factory StoryState.playing() = StoryPlaying;
  const factory StoryState.completed() = StoryCompleted;
  const factory StoryState.error({required String errorMessage}) = StoryError;
}
