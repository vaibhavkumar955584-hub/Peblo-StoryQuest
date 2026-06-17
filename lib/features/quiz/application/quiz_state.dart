import 'package:freezed_annotation/freezed_annotation.dart';

part 'quiz_state.freezed.dart';

@freezed
sealed class QuizState with _$QuizState {
  const factory QuizState.hidden() = QuizHidden;
  const factory QuizState.visible({String? selectedOption}) = QuizVisible;
  const factory QuizState.answeredCorrect() = QuizAnsweredCorrect;
  const factory QuizState.answeredIncorrect({required String selectedOption}) = QuizAnsweredIncorrect;
}
