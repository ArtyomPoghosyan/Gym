// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'training_meta.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TrainingMeta _$TrainingMetaFromJson(Map<String, dynamic> json) {
  return _TrainingMeta.fromJson(json);
}

/// @nodoc
mixin _$TrainingMeta {
  int get totalPages => throw _privateConstructorUsedError;
  int get totalExercises => throw _privateConstructorUsedError;
  int get currentPage => throw _privateConstructorUsedError;
  String? get previousPage => throw _privateConstructorUsedError;
  String? get nextPage => throw _privateConstructorUsedError;

  /// Serializes this TrainingMeta to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TrainingMeta
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TrainingMetaCopyWith<TrainingMeta> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TrainingMetaCopyWith<$Res> {
  factory $TrainingMetaCopyWith(
          TrainingMeta value, $Res Function(TrainingMeta) then) =
      _$TrainingMetaCopyWithImpl<$Res, TrainingMeta>;
  @useResult
  $Res call(
      {int totalPages,
      int totalExercises,
      int currentPage,
      String? previousPage,
      String? nextPage});
}

/// @nodoc
class _$TrainingMetaCopyWithImpl<$Res, $Val extends TrainingMeta>
    implements $TrainingMetaCopyWith<$Res> {
  _$TrainingMetaCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TrainingMeta
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalPages = null,
    Object? totalExercises = null,
    Object? currentPage = null,
    Object? previousPage = freezed,
    Object? nextPage = freezed,
  }) {
    return _then(_value.copyWith(
      totalPages: null == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int,
      totalExercises: null == totalExercises
          ? _value.totalExercises
          : totalExercises // ignore: cast_nullable_to_non_nullable
              as int,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      previousPage: freezed == previousPage
          ? _value.previousPage
          : previousPage // ignore: cast_nullable_to_non_nullable
              as String?,
      nextPage: freezed == nextPage
          ? _value.nextPage
          : nextPage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TrainingMetaImplCopyWith<$Res>
    implements $TrainingMetaCopyWith<$Res> {
  factory _$$TrainingMetaImplCopyWith(
          _$TrainingMetaImpl value, $Res Function(_$TrainingMetaImpl) then) =
      __$$TrainingMetaImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int totalPages,
      int totalExercises,
      int currentPage,
      String? previousPage,
      String? nextPage});
}

/// @nodoc
class __$$TrainingMetaImplCopyWithImpl<$Res>
    extends _$TrainingMetaCopyWithImpl<$Res, _$TrainingMetaImpl>
    implements _$$TrainingMetaImplCopyWith<$Res> {
  __$$TrainingMetaImplCopyWithImpl(
      _$TrainingMetaImpl _value, $Res Function(_$TrainingMetaImpl) _then)
      : super(_value, _then);

  /// Create a copy of TrainingMeta
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalPages = null,
    Object? totalExercises = null,
    Object? currentPage = null,
    Object? previousPage = freezed,
    Object? nextPage = freezed,
  }) {
    return _then(_$TrainingMetaImpl(
      totalPages: null == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int,
      totalExercises: null == totalExercises
          ? _value.totalExercises
          : totalExercises // ignore: cast_nullable_to_non_nullable
              as int,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      previousPage: freezed == previousPage
          ? _value.previousPage
          : previousPage // ignore: cast_nullable_to_non_nullable
              as String?,
      nextPage: freezed == nextPage
          ? _value.nextPage
          : nextPage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TrainingMetaImpl implements _TrainingMeta {
  const _$TrainingMetaImpl(
      {required this.totalPages,
      required this.totalExercises,
      required this.currentPage,
      this.previousPage,
      this.nextPage});

  factory _$TrainingMetaImpl.fromJson(Map<String, dynamic> json) =>
      _$$TrainingMetaImplFromJson(json);

  @override
  final int totalPages;
  @override
  final int totalExercises;
  @override
  final int currentPage;
  @override
  final String? previousPage;
  @override
  final String? nextPage;

  @override
  String toString() {
    return 'TrainingMeta(totalPages: $totalPages, totalExercises: $totalExercises, currentPage: $currentPage, previousPage: $previousPage, nextPage: $nextPage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrainingMetaImpl &&
            (identical(other.totalPages, totalPages) ||
                other.totalPages == totalPages) &&
            (identical(other.totalExercises, totalExercises) ||
                other.totalExercises == totalExercises) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.previousPage, previousPage) ||
                other.previousPage == previousPage) &&
            (identical(other.nextPage, nextPage) ||
                other.nextPage == nextPage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, totalPages, totalExercises,
      currentPage, previousPage, nextPage);

  /// Create a copy of TrainingMeta
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TrainingMetaImplCopyWith<_$TrainingMetaImpl> get copyWith =>
      __$$TrainingMetaImplCopyWithImpl<_$TrainingMetaImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TrainingMetaImplToJson(
      this,
    );
  }
}

abstract class _TrainingMeta implements TrainingMeta {
  const factory _TrainingMeta(
      {required final int totalPages,
      required final int totalExercises,
      required final int currentPage,
      final String? previousPage,
      final String? nextPage}) = _$TrainingMetaImpl;

  factory _TrainingMeta.fromJson(Map<String, dynamic> json) =
      _$TrainingMetaImpl.fromJson;

  @override
  int get totalPages;
  @override
  int get totalExercises;
  @override
  int get currentPage;
  @override
  String? get previousPage;
  @override
  String? get nextPage;

  /// Create a copy of TrainingMeta
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TrainingMetaImplCopyWith<_$TrainingMetaImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
