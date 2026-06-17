// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'story_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$StoryState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(String message) preparing,
    required TResult Function() playing,
    required TResult Function() completed,
    required TResult Function(String errorMessage) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(String message)? preparing,
    TResult? Function()? playing,
    TResult? Function()? completed,
    TResult? Function(String errorMessage)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(String message)? preparing,
    TResult Function()? playing,
    TResult Function()? completed,
    TResult Function(String errorMessage)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(StoryInitial value) initial,
    required TResult Function(StoryPreparing value) preparing,
    required TResult Function(StoryPlaying value) playing,
    required TResult Function(StoryCompleted value) completed,
    required TResult Function(StoryError value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StoryInitial value)? initial,
    TResult? Function(StoryPreparing value)? preparing,
    TResult? Function(StoryPlaying value)? playing,
    TResult? Function(StoryCompleted value)? completed,
    TResult? Function(StoryError value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StoryInitial value)? initial,
    TResult Function(StoryPreparing value)? preparing,
    TResult Function(StoryPlaying value)? playing,
    TResult Function(StoryCompleted value)? completed,
    TResult Function(StoryError value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StoryStateCopyWith<$Res> {
  factory $StoryStateCopyWith(
          StoryState value, $Res Function(StoryState) then) =
      _$StoryStateCopyWithImpl<$Res, StoryState>;
}

/// @nodoc
class _$StoryStateCopyWithImpl<$Res, $Val extends StoryState>
    implements $StoryStateCopyWith<$Res> {
  _$StoryStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$StoryInitialImplCopyWith<$Res> {
  factory _$$StoryInitialImplCopyWith(
          _$StoryInitialImpl value, $Res Function(_$StoryInitialImpl) then) =
      __$$StoryInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StoryInitialImplCopyWithImpl<$Res>
    extends _$StoryStateCopyWithImpl<$Res, _$StoryInitialImpl>
    implements _$$StoryInitialImplCopyWith<$Res> {
  __$$StoryInitialImplCopyWithImpl(
      _$StoryInitialImpl _value, $Res Function(_$StoryInitialImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$StoryInitialImpl implements StoryInitial {
  const _$StoryInitialImpl();

  @override
  String toString() {
    return 'StoryState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$StoryInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(String message) preparing,
    required TResult Function() playing,
    required TResult Function() completed,
    required TResult Function(String errorMessage) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(String message)? preparing,
    TResult? Function()? playing,
    TResult? Function()? completed,
    TResult? Function(String errorMessage)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(String message)? preparing,
    TResult Function()? playing,
    TResult Function()? completed,
    TResult Function(String errorMessage)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(StoryInitial value) initial,
    required TResult Function(StoryPreparing value) preparing,
    required TResult Function(StoryPlaying value) playing,
    required TResult Function(StoryCompleted value) completed,
    required TResult Function(StoryError value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StoryInitial value)? initial,
    TResult? Function(StoryPreparing value)? preparing,
    TResult? Function(StoryPlaying value)? playing,
    TResult? Function(StoryCompleted value)? completed,
    TResult? Function(StoryError value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StoryInitial value)? initial,
    TResult Function(StoryPreparing value)? preparing,
    TResult Function(StoryPlaying value)? playing,
    TResult Function(StoryCompleted value)? completed,
    TResult Function(StoryError value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class StoryInitial implements StoryState {
  const factory StoryInitial() = _$StoryInitialImpl;
}

/// @nodoc
abstract class _$$StoryPreparingImplCopyWith<$Res> {
  factory _$$StoryPreparingImplCopyWith(_$StoryPreparingImpl value,
          $Res Function(_$StoryPreparingImpl) then) =
      __$$StoryPreparingImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$StoryPreparingImplCopyWithImpl<$Res>
    extends _$StoryStateCopyWithImpl<$Res, _$StoryPreparingImpl>
    implements _$$StoryPreparingImplCopyWith<$Res> {
  __$$StoryPreparingImplCopyWithImpl(
      _$StoryPreparingImpl _value, $Res Function(_$StoryPreparingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$StoryPreparingImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$StoryPreparingImpl implements StoryPreparing {
  const _$StoryPreparingImpl({required this.message});

  @override
  final String message;

  @override
  String toString() {
    return 'StoryState.preparing(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryPreparingImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StoryPreparingImplCopyWith<_$StoryPreparingImpl> get copyWith =>
      __$$StoryPreparingImplCopyWithImpl<_$StoryPreparingImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(String message) preparing,
    required TResult Function() playing,
    required TResult Function() completed,
    required TResult Function(String errorMessage) error,
  }) {
    return preparing(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(String message)? preparing,
    TResult? Function()? playing,
    TResult? Function()? completed,
    TResult? Function(String errorMessage)? error,
  }) {
    return preparing?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(String message)? preparing,
    TResult Function()? playing,
    TResult Function()? completed,
    TResult Function(String errorMessage)? error,
    required TResult orElse(),
  }) {
    if (preparing != null) {
      return preparing(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(StoryInitial value) initial,
    required TResult Function(StoryPreparing value) preparing,
    required TResult Function(StoryPlaying value) playing,
    required TResult Function(StoryCompleted value) completed,
    required TResult Function(StoryError value) error,
  }) {
    return preparing(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StoryInitial value)? initial,
    TResult? Function(StoryPreparing value)? preparing,
    TResult? Function(StoryPlaying value)? playing,
    TResult? Function(StoryCompleted value)? completed,
    TResult? Function(StoryError value)? error,
  }) {
    return preparing?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StoryInitial value)? initial,
    TResult Function(StoryPreparing value)? preparing,
    TResult Function(StoryPlaying value)? playing,
    TResult Function(StoryCompleted value)? completed,
    TResult Function(StoryError value)? error,
    required TResult orElse(),
  }) {
    if (preparing != null) {
      return preparing(this);
    }
    return orElse();
  }
}

abstract class StoryPreparing implements StoryState {
  const factory StoryPreparing({required final String message}) =
      _$StoryPreparingImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$StoryPreparingImplCopyWith<_$StoryPreparingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$StoryPlayingImplCopyWith<$Res> {
  factory _$$StoryPlayingImplCopyWith(
          _$StoryPlayingImpl value, $Res Function(_$StoryPlayingImpl) then) =
      __$$StoryPlayingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StoryPlayingImplCopyWithImpl<$Res>
    extends _$StoryStateCopyWithImpl<$Res, _$StoryPlayingImpl>
    implements _$$StoryPlayingImplCopyWith<$Res> {
  __$$StoryPlayingImplCopyWithImpl(
      _$StoryPlayingImpl _value, $Res Function(_$StoryPlayingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$StoryPlayingImpl implements StoryPlaying {
  const _$StoryPlayingImpl();

  @override
  String toString() {
    return 'StoryState.playing()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$StoryPlayingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(String message) preparing,
    required TResult Function() playing,
    required TResult Function() completed,
    required TResult Function(String errorMessage) error,
  }) {
    return playing();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(String message)? preparing,
    TResult? Function()? playing,
    TResult? Function()? completed,
    TResult? Function(String errorMessage)? error,
  }) {
    return playing?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(String message)? preparing,
    TResult Function()? playing,
    TResult Function()? completed,
    TResult Function(String errorMessage)? error,
    required TResult orElse(),
  }) {
    if (playing != null) {
      return playing();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(StoryInitial value) initial,
    required TResult Function(StoryPreparing value) preparing,
    required TResult Function(StoryPlaying value) playing,
    required TResult Function(StoryCompleted value) completed,
    required TResult Function(StoryError value) error,
  }) {
    return playing(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StoryInitial value)? initial,
    TResult? Function(StoryPreparing value)? preparing,
    TResult? Function(StoryPlaying value)? playing,
    TResult? Function(StoryCompleted value)? completed,
    TResult? Function(StoryError value)? error,
  }) {
    return playing?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StoryInitial value)? initial,
    TResult Function(StoryPreparing value)? preparing,
    TResult Function(StoryPlaying value)? playing,
    TResult Function(StoryCompleted value)? completed,
    TResult Function(StoryError value)? error,
    required TResult orElse(),
  }) {
    if (playing != null) {
      return playing(this);
    }
    return orElse();
  }
}

abstract class StoryPlaying implements StoryState {
  const factory StoryPlaying() = _$StoryPlayingImpl;
}

/// @nodoc
abstract class _$$StoryCompletedImplCopyWith<$Res> {
  factory _$$StoryCompletedImplCopyWith(_$StoryCompletedImpl value,
          $Res Function(_$StoryCompletedImpl) then) =
      __$$StoryCompletedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StoryCompletedImplCopyWithImpl<$Res>
    extends _$StoryStateCopyWithImpl<$Res, _$StoryCompletedImpl>
    implements _$$StoryCompletedImplCopyWith<$Res> {
  __$$StoryCompletedImplCopyWithImpl(
      _$StoryCompletedImpl _value, $Res Function(_$StoryCompletedImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$StoryCompletedImpl implements StoryCompleted {
  const _$StoryCompletedImpl();

  @override
  String toString() {
    return 'StoryState.completed()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$StoryCompletedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(String message) preparing,
    required TResult Function() playing,
    required TResult Function() completed,
    required TResult Function(String errorMessage) error,
  }) {
    return completed();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(String message)? preparing,
    TResult? Function()? playing,
    TResult? Function()? completed,
    TResult? Function(String errorMessage)? error,
  }) {
    return completed?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(String message)? preparing,
    TResult Function()? playing,
    TResult Function()? completed,
    TResult Function(String errorMessage)? error,
    required TResult orElse(),
  }) {
    if (completed != null) {
      return completed();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(StoryInitial value) initial,
    required TResult Function(StoryPreparing value) preparing,
    required TResult Function(StoryPlaying value) playing,
    required TResult Function(StoryCompleted value) completed,
    required TResult Function(StoryError value) error,
  }) {
    return completed(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StoryInitial value)? initial,
    TResult? Function(StoryPreparing value)? preparing,
    TResult? Function(StoryPlaying value)? playing,
    TResult? Function(StoryCompleted value)? completed,
    TResult? Function(StoryError value)? error,
  }) {
    return completed?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StoryInitial value)? initial,
    TResult Function(StoryPreparing value)? preparing,
    TResult Function(StoryPlaying value)? playing,
    TResult Function(StoryCompleted value)? completed,
    TResult Function(StoryError value)? error,
    required TResult orElse(),
  }) {
    if (completed != null) {
      return completed(this);
    }
    return orElse();
  }
}

abstract class StoryCompleted implements StoryState {
  const factory StoryCompleted() = _$StoryCompletedImpl;
}

/// @nodoc
abstract class _$$StoryErrorImplCopyWith<$Res> {
  factory _$$StoryErrorImplCopyWith(
          _$StoryErrorImpl value, $Res Function(_$StoryErrorImpl) then) =
      __$$StoryErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String errorMessage});
}

/// @nodoc
class __$$StoryErrorImplCopyWithImpl<$Res>
    extends _$StoryStateCopyWithImpl<$Res, _$StoryErrorImpl>
    implements _$$StoryErrorImplCopyWith<$Res> {
  __$$StoryErrorImplCopyWithImpl(
      _$StoryErrorImpl _value, $Res Function(_$StoryErrorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? errorMessage = null,
  }) {
    return _then(_$StoryErrorImpl(
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$StoryErrorImpl implements StoryError {
  const _$StoryErrorImpl({required this.errorMessage});

  @override
  final String errorMessage;

  @override
  String toString() {
    return 'StoryState.error(errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryErrorImpl &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, errorMessage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StoryErrorImplCopyWith<_$StoryErrorImpl> get copyWith =>
      __$$StoryErrorImplCopyWithImpl<_$StoryErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(String message) preparing,
    required TResult Function() playing,
    required TResult Function() completed,
    required TResult Function(String errorMessage) error,
  }) {
    return error(errorMessage);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(String message)? preparing,
    TResult? Function()? playing,
    TResult? Function()? completed,
    TResult? Function(String errorMessage)? error,
  }) {
    return error?.call(errorMessage);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(String message)? preparing,
    TResult Function()? playing,
    TResult Function()? completed,
    TResult Function(String errorMessage)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(errorMessage);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(StoryInitial value) initial,
    required TResult Function(StoryPreparing value) preparing,
    required TResult Function(StoryPlaying value) playing,
    required TResult Function(StoryCompleted value) completed,
    required TResult Function(StoryError value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(StoryInitial value)? initial,
    TResult? Function(StoryPreparing value)? preparing,
    TResult? Function(StoryPlaying value)? playing,
    TResult? Function(StoryCompleted value)? completed,
    TResult? Function(StoryError value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(StoryInitial value)? initial,
    TResult Function(StoryPreparing value)? preparing,
    TResult Function(StoryPlaying value)? playing,
    TResult Function(StoryCompleted value)? completed,
    TResult Function(StoryError value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class StoryError implements StoryState {
  const factory StoryError({required final String errorMessage}) =
      _$StoryErrorImpl;

  String get errorMessage;
  @JsonKey(ignore: true)
  _$$StoryErrorImplCopyWith<_$StoryErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
