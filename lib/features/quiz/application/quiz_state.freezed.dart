// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quiz_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$QuizState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() hidden,
    required TResult Function(String? selectedOption) visible,
    required TResult Function() answeredCorrect,
    required TResult Function(String selectedOption) answeredIncorrect,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? hidden,
    TResult? Function(String? selectedOption)? visible,
    TResult? Function()? answeredCorrect,
    TResult? Function(String selectedOption)? answeredIncorrect,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? hidden,
    TResult Function(String? selectedOption)? visible,
    TResult Function()? answeredCorrect,
    TResult Function(String selectedOption)? answeredIncorrect,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(QuizHidden value) hidden,
    required TResult Function(QuizVisible value) visible,
    required TResult Function(QuizAnsweredCorrect value) answeredCorrect,
    required TResult Function(QuizAnsweredIncorrect value) answeredIncorrect,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(QuizHidden value)? hidden,
    TResult? Function(QuizVisible value)? visible,
    TResult? Function(QuizAnsweredCorrect value)? answeredCorrect,
    TResult? Function(QuizAnsweredIncorrect value)? answeredIncorrect,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(QuizHidden value)? hidden,
    TResult Function(QuizVisible value)? visible,
    TResult Function(QuizAnsweredCorrect value)? answeredCorrect,
    TResult Function(QuizAnsweredIncorrect value)? answeredIncorrect,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuizStateCopyWith<$Res> {
  factory $QuizStateCopyWith(QuizState value, $Res Function(QuizState) then) =
      _$QuizStateCopyWithImpl<$Res, QuizState>;
}

/// @nodoc
class _$QuizStateCopyWithImpl<$Res, $Val extends QuizState>
    implements $QuizStateCopyWith<$Res> {
  _$QuizStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$QuizHiddenImplCopyWith<$Res> {
  factory _$$QuizHiddenImplCopyWith(
          _$QuizHiddenImpl value, $Res Function(_$QuizHiddenImpl) then) =
      __$$QuizHiddenImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$QuizHiddenImplCopyWithImpl<$Res>
    extends _$QuizStateCopyWithImpl<$Res, _$QuizHiddenImpl>
    implements _$$QuizHiddenImplCopyWith<$Res> {
  __$$QuizHiddenImplCopyWithImpl(
      _$QuizHiddenImpl _value, $Res Function(_$QuizHiddenImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$QuizHiddenImpl implements QuizHidden {
  const _$QuizHiddenImpl();

  @override
  String toString() {
    return 'QuizState.hidden()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$QuizHiddenImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() hidden,
    required TResult Function(String? selectedOption) visible,
    required TResult Function() answeredCorrect,
    required TResult Function(String selectedOption) answeredIncorrect,
  }) {
    return hidden();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? hidden,
    TResult? Function(String? selectedOption)? visible,
    TResult? Function()? answeredCorrect,
    TResult? Function(String selectedOption)? answeredIncorrect,
  }) {
    return hidden?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? hidden,
    TResult Function(String? selectedOption)? visible,
    TResult Function()? answeredCorrect,
    TResult Function(String selectedOption)? answeredIncorrect,
    required TResult orElse(),
  }) {
    if (hidden != null) {
      return hidden();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(QuizHidden value) hidden,
    required TResult Function(QuizVisible value) visible,
    required TResult Function(QuizAnsweredCorrect value) answeredCorrect,
    required TResult Function(QuizAnsweredIncorrect value) answeredIncorrect,
  }) {
    return hidden(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(QuizHidden value)? hidden,
    TResult? Function(QuizVisible value)? visible,
    TResult? Function(QuizAnsweredCorrect value)? answeredCorrect,
    TResult? Function(QuizAnsweredIncorrect value)? answeredIncorrect,
  }) {
    return hidden?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(QuizHidden value)? hidden,
    TResult Function(QuizVisible value)? visible,
    TResult Function(QuizAnsweredCorrect value)? answeredCorrect,
    TResult Function(QuizAnsweredIncorrect value)? answeredIncorrect,
    required TResult orElse(),
  }) {
    if (hidden != null) {
      return hidden(this);
    }
    return orElse();
  }
}

abstract class QuizHidden implements QuizState {
  const factory QuizHidden() = _$QuizHiddenImpl;
}

/// @nodoc
abstract class _$$QuizVisibleImplCopyWith<$Res> {
  factory _$$QuizVisibleImplCopyWith(
          _$QuizVisibleImpl value, $Res Function(_$QuizVisibleImpl) then) =
      __$$QuizVisibleImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? selectedOption});
}

/// @nodoc
class __$$QuizVisibleImplCopyWithImpl<$Res>
    extends _$QuizStateCopyWithImpl<$Res, _$QuizVisibleImpl>
    implements _$$QuizVisibleImplCopyWith<$Res> {
  __$$QuizVisibleImplCopyWithImpl(
      _$QuizVisibleImpl _value, $Res Function(_$QuizVisibleImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectedOption = freezed,
  }) {
    return _then(_$QuizVisibleImpl(
      selectedOption: freezed == selectedOption
          ? _value.selectedOption
          : selectedOption // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$QuizVisibleImpl implements QuizVisible {
  const _$QuizVisibleImpl({this.selectedOption});

  @override
  final String? selectedOption;

  @override
  String toString() {
    return 'QuizState.visible(selectedOption: $selectedOption)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuizVisibleImpl &&
            (identical(other.selectedOption, selectedOption) ||
                other.selectedOption == selectedOption));
  }

  @override
  int get hashCode => Object.hash(runtimeType, selectedOption);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuizVisibleImplCopyWith<_$QuizVisibleImpl> get copyWith =>
      __$$QuizVisibleImplCopyWithImpl<_$QuizVisibleImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() hidden,
    required TResult Function(String? selectedOption) visible,
    required TResult Function() answeredCorrect,
    required TResult Function(String selectedOption) answeredIncorrect,
  }) {
    return visible(selectedOption);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? hidden,
    TResult? Function(String? selectedOption)? visible,
    TResult? Function()? answeredCorrect,
    TResult? Function(String selectedOption)? answeredIncorrect,
  }) {
    return visible?.call(selectedOption);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? hidden,
    TResult Function(String? selectedOption)? visible,
    TResult Function()? answeredCorrect,
    TResult Function(String selectedOption)? answeredIncorrect,
    required TResult orElse(),
  }) {
    if (visible != null) {
      return visible(selectedOption);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(QuizHidden value) hidden,
    required TResult Function(QuizVisible value) visible,
    required TResult Function(QuizAnsweredCorrect value) answeredCorrect,
    required TResult Function(QuizAnsweredIncorrect value) answeredIncorrect,
  }) {
    return visible(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(QuizHidden value)? hidden,
    TResult? Function(QuizVisible value)? visible,
    TResult? Function(QuizAnsweredCorrect value)? answeredCorrect,
    TResult? Function(QuizAnsweredIncorrect value)? answeredIncorrect,
  }) {
    return visible?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(QuizHidden value)? hidden,
    TResult Function(QuizVisible value)? visible,
    TResult Function(QuizAnsweredCorrect value)? answeredCorrect,
    TResult Function(QuizAnsweredIncorrect value)? answeredIncorrect,
    required TResult orElse(),
  }) {
    if (visible != null) {
      return visible(this);
    }
    return orElse();
  }
}

abstract class QuizVisible implements QuizState {
  const factory QuizVisible({final String? selectedOption}) = _$QuizVisibleImpl;

  String? get selectedOption;
  @JsonKey(ignore: true)
  _$$QuizVisibleImplCopyWith<_$QuizVisibleImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$QuizAnsweredCorrectImplCopyWith<$Res> {
  factory _$$QuizAnsweredCorrectImplCopyWith(_$QuizAnsweredCorrectImpl value,
          $Res Function(_$QuizAnsweredCorrectImpl) then) =
      __$$QuizAnsweredCorrectImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$QuizAnsweredCorrectImplCopyWithImpl<$Res>
    extends _$QuizStateCopyWithImpl<$Res, _$QuizAnsweredCorrectImpl>
    implements _$$QuizAnsweredCorrectImplCopyWith<$Res> {
  __$$QuizAnsweredCorrectImplCopyWithImpl(_$QuizAnsweredCorrectImpl _value,
      $Res Function(_$QuizAnsweredCorrectImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$QuizAnsweredCorrectImpl implements QuizAnsweredCorrect {
  const _$QuizAnsweredCorrectImpl();

  @override
  String toString() {
    return 'QuizState.answeredCorrect()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuizAnsweredCorrectImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() hidden,
    required TResult Function(String? selectedOption) visible,
    required TResult Function() answeredCorrect,
    required TResult Function(String selectedOption) answeredIncorrect,
  }) {
    return answeredCorrect();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? hidden,
    TResult? Function(String? selectedOption)? visible,
    TResult? Function()? answeredCorrect,
    TResult? Function(String selectedOption)? answeredIncorrect,
  }) {
    return answeredCorrect?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? hidden,
    TResult Function(String? selectedOption)? visible,
    TResult Function()? answeredCorrect,
    TResult Function(String selectedOption)? answeredIncorrect,
    required TResult orElse(),
  }) {
    if (answeredCorrect != null) {
      return answeredCorrect();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(QuizHidden value) hidden,
    required TResult Function(QuizVisible value) visible,
    required TResult Function(QuizAnsweredCorrect value) answeredCorrect,
    required TResult Function(QuizAnsweredIncorrect value) answeredIncorrect,
  }) {
    return answeredCorrect(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(QuizHidden value)? hidden,
    TResult? Function(QuizVisible value)? visible,
    TResult? Function(QuizAnsweredCorrect value)? answeredCorrect,
    TResult? Function(QuizAnsweredIncorrect value)? answeredIncorrect,
  }) {
    return answeredCorrect?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(QuizHidden value)? hidden,
    TResult Function(QuizVisible value)? visible,
    TResult Function(QuizAnsweredCorrect value)? answeredCorrect,
    TResult Function(QuizAnsweredIncorrect value)? answeredIncorrect,
    required TResult orElse(),
  }) {
    if (answeredCorrect != null) {
      return answeredCorrect(this);
    }
    return orElse();
  }
}

abstract class QuizAnsweredCorrect implements QuizState {
  const factory QuizAnsweredCorrect() = _$QuizAnsweredCorrectImpl;
}

/// @nodoc
abstract class _$$QuizAnsweredIncorrectImplCopyWith<$Res> {
  factory _$$QuizAnsweredIncorrectImplCopyWith(
          _$QuizAnsweredIncorrectImpl value,
          $Res Function(_$QuizAnsweredIncorrectImpl) then) =
      __$$QuizAnsweredIncorrectImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String selectedOption});
}

/// @nodoc
class __$$QuizAnsweredIncorrectImplCopyWithImpl<$Res>
    extends _$QuizStateCopyWithImpl<$Res, _$QuizAnsweredIncorrectImpl>
    implements _$$QuizAnsweredIncorrectImplCopyWith<$Res> {
  __$$QuizAnsweredIncorrectImplCopyWithImpl(_$QuizAnsweredIncorrectImpl _value,
      $Res Function(_$QuizAnsweredIncorrectImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectedOption = null,
  }) {
    return _then(_$QuizAnsweredIncorrectImpl(
      selectedOption: null == selectedOption
          ? _value.selectedOption
          : selectedOption // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$QuizAnsweredIncorrectImpl implements QuizAnsweredIncorrect {
  const _$QuizAnsweredIncorrectImpl({required this.selectedOption});

  @override
  final String selectedOption;

  @override
  String toString() {
    return 'QuizState.answeredIncorrect(selectedOption: $selectedOption)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuizAnsweredIncorrectImpl &&
            (identical(other.selectedOption, selectedOption) ||
                other.selectedOption == selectedOption));
  }

  @override
  int get hashCode => Object.hash(runtimeType, selectedOption);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuizAnsweredIncorrectImplCopyWith<_$QuizAnsweredIncorrectImpl>
      get copyWith => __$$QuizAnsweredIncorrectImplCopyWithImpl<
          _$QuizAnsweredIncorrectImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() hidden,
    required TResult Function(String? selectedOption) visible,
    required TResult Function() answeredCorrect,
    required TResult Function(String selectedOption) answeredIncorrect,
  }) {
    return answeredIncorrect(selectedOption);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? hidden,
    TResult? Function(String? selectedOption)? visible,
    TResult? Function()? answeredCorrect,
    TResult? Function(String selectedOption)? answeredIncorrect,
  }) {
    return answeredIncorrect?.call(selectedOption);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? hidden,
    TResult Function(String? selectedOption)? visible,
    TResult Function()? answeredCorrect,
    TResult Function(String selectedOption)? answeredIncorrect,
    required TResult orElse(),
  }) {
    if (answeredIncorrect != null) {
      return answeredIncorrect(selectedOption);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(QuizHidden value) hidden,
    required TResult Function(QuizVisible value) visible,
    required TResult Function(QuizAnsweredCorrect value) answeredCorrect,
    required TResult Function(QuizAnsweredIncorrect value) answeredIncorrect,
  }) {
    return answeredIncorrect(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(QuizHidden value)? hidden,
    TResult? Function(QuizVisible value)? visible,
    TResult? Function(QuizAnsweredCorrect value)? answeredCorrect,
    TResult? Function(QuizAnsweredIncorrect value)? answeredIncorrect,
  }) {
    return answeredIncorrect?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(QuizHidden value)? hidden,
    TResult Function(QuizVisible value)? visible,
    TResult Function(QuizAnsweredCorrect value)? answeredCorrect,
    TResult Function(QuizAnsweredIncorrect value)? answeredIncorrect,
    required TResult orElse(),
  }) {
    if (answeredIncorrect != null) {
      return answeredIncorrect(this);
    }
    return orElse();
  }
}

abstract class QuizAnsweredIncorrect implements QuizState {
  const factory QuizAnsweredIncorrect({required final String selectedOption}) =
      _$QuizAnsweredIncorrectImpl;

  String get selectedOption;
  @JsonKey(ignore: true)
  _$$QuizAnsweredIncorrectImplCopyWith<_$QuizAnsweredIncorrectImpl>
      get copyWith => throw _privateConstructorUsedError;
}
