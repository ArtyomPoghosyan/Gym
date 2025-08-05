// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meta_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MetaCurrentBodyEntities _$MetaCurrentBodyEntitiesFromJson(
    Map<String, dynamic> json) {
  return _MetaCurrentBodyEntities.fromJson(json);
}

/// @nodoc
mixin _$MetaCurrentBodyEntities {
  int get totalPages => throw _privateConstructorUsedError;
  int get totalExercises => throw _privateConstructorUsedError;
  int get currentPage => throw _privateConstructorUsedError;
  String? get previousPage => throw _privateConstructorUsedError;
  String? get nextPage => throw _privateConstructorUsedError;

  /// Serializes this MetaCurrentBodyEntities to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MetaCurrentBodyEntities
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MetaCurrentBodyEntitiesCopyWith<MetaCurrentBodyEntities> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MetaCurrentBodyEntitiesCopyWith<$Res> {
  factory $MetaCurrentBodyEntitiesCopyWith(MetaCurrentBodyEntities value,
          $Res Function(MetaCurrentBodyEntities) then) =
      _$MetaCurrentBodyEntitiesCopyWithImpl<$Res, MetaCurrentBodyEntities>;
  @useResult
  $Res call(
      {int totalPages,
      int totalExercises,
      int currentPage,
      String? previousPage,
      String? nextPage});
}

/// @nodoc
class _$MetaCurrentBodyEntitiesCopyWithImpl<$Res,
        $Val extends MetaCurrentBodyEntities>
    implements $MetaCurrentBodyEntitiesCopyWith<$Res> {
  _$MetaCurrentBodyEntitiesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MetaCurrentBodyEntities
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
abstract class _$$MetaCurrentBodyEntitiesImplCopyWith<$Res>
    implements $MetaCurrentBodyEntitiesCopyWith<$Res> {
  factory _$$MetaCurrentBodyEntitiesImplCopyWith(
          _$MetaCurrentBodyEntitiesImpl value,
          $Res Function(_$MetaCurrentBodyEntitiesImpl) then) =
      __$$MetaCurrentBodyEntitiesImplCopyWithImpl<$Res>;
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
class __$$MetaCurrentBodyEntitiesImplCopyWithImpl<$Res>
    extends _$MetaCurrentBodyEntitiesCopyWithImpl<$Res,
        _$MetaCurrentBodyEntitiesImpl>
    implements _$$MetaCurrentBodyEntitiesImplCopyWith<$Res> {
  __$$MetaCurrentBodyEntitiesImplCopyWithImpl(
      _$MetaCurrentBodyEntitiesImpl _value,
      $Res Function(_$MetaCurrentBodyEntitiesImpl) _then)
      : super(_value, _then);

  /// Create a copy of MetaCurrentBodyEntities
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
    return _then(_$MetaCurrentBodyEntitiesImpl(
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
class _$MetaCurrentBodyEntitiesImpl implements _MetaCurrentBodyEntities {
  _$MetaCurrentBodyEntitiesImpl(
      {required this.totalPages,
      required this.totalExercises,
      required this.currentPage,
      this.previousPage,
      this.nextPage});

  factory _$MetaCurrentBodyEntitiesImpl.fromJson(Map<String, dynamic> json) =>
      _$$MetaCurrentBodyEntitiesImplFromJson(json);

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
    return 'MetaCurrentBodyEntities(totalPages: $totalPages, totalExercises: $totalExercises, currentPage: $currentPage, previousPage: $previousPage, nextPage: $nextPage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MetaCurrentBodyEntitiesImpl &&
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

  /// Create a copy of MetaCurrentBodyEntities
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MetaCurrentBodyEntitiesImplCopyWith<_$MetaCurrentBodyEntitiesImpl>
      get copyWith => __$$MetaCurrentBodyEntitiesImplCopyWithImpl<
          _$MetaCurrentBodyEntitiesImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MetaCurrentBodyEntitiesImplToJson(
      this,
    );
  }
}

abstract class _MetaCurrentBodyEntities implements MetaCurrentBodyEntities {
  factory _MetaCurrentBodyEntities(
      {required final int totalPages,
      required final int totalExercises,
      required final int currentPage,
      final String? previousPage,
      final String? nextPage}) = _$MetaCurrentBodyEntitiesImpl;

  factory _MetaCurrentBodyEntities.fromJson(Map<String, dynamic> json) =
      _$MetaCurrentBodyEntitiesImpl.fromJson;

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

  /// Create a copy of MetaCurrentBodyEntities
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MetaCurrentBodyEntitiesImplCopyWith<_$MetaCurrentBodyEntitiesImpl>
      get copyWith => throw _privateConstructorUsedError;
}
