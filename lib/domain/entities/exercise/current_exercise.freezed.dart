// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'current_exercise.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CurrentExerciseEntity _$CurrentExerciseEntityFromJson(
    Map<String, dynamic> json) {
  return _CurrentExerciseEntity.fromJson(json);
}

/// @nodoc
mixin _$CurrentExerciseEntity {
  bool get success => throw _privateConstructorUsedError;
  BodyDataEntities get data => throw _privateConstructorUsedError;

  /// Serializes this CurrentExerciseEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CurrentExerciseEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CurrentExerciseEntityCopyWith<CurrentExerciseEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CurrentExerciseEntityCopyWith<$Res> {
  factory $CurrentExerciseEntityCopyWith(CurrentExerciseEntity value,
          $Res Function(CurrentExerciseEntity) then) =
      _$CurrentExerciseEntityCopyWithImpl<$Res, CurrentExerciseEntity>;
  @useResult
  $Res call({bool success, BodyDataEntities data});

  $BodyDataEntitiesCopyWith<$Res> get data;
}

/// @nodoc
class _$CurrentExerciseEntityCopyWithImpl<$Res,
        $Val extends CurrentExerciseEntity>
    implements $CurrentExerciseEntityCopyWith<$Res> {
  _$CurrentExerciseEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CurrentExerciseEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as BodyDataEntities,
    ) as $Val);
  }

  /// Create a copy of CurrentExerciseEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $BodyDataEntitiesCopyWith<$Res> get data {
    return $BodyDataEntitiesCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CurrentExerciseEntityImplCopyWith<$Res>
    implements $CurrentExerciseEntityCopyWith<$Res> {
  factory _$$CurrentExerciseEntityImplCopyWith(
          _$CurrentExerciseEntityImpl value,
          $Res Function(_$CurrentExerciseEntityImpl) then) =
      __$$CurrentExerciseEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool success, BodyDataEntities data});

  @override
  $BodyDataEntitiesCopyWith<$Res> get data;
}

/// @nodoc
class __$$CurrentExerciseEntityImplCopyWithImpl<$Res>
    extends _$CurrentExerciseEntityCopyWithImpl<$Res,
        _$CurrentExerciseEntityImpl>
    implements _$$CurrentExerciseEntityImplCopyWith<$Res> {
  __$$CurrentExerciseEntityImplCopyWithImpl(_$CurrentExerciseEntityImpl _value,
      $Res Function(_$CurrentExerciseEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of CurrentExerciseEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? data = null,
  }) {
    return _then(_$CurrentExerciseEntityImpl(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as BodyDataEntities,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CurrentExerciseEntityImpl
    with DiagnosticableTreeMixin
    implements _CurrentExerciseEntity {
  _$CurrentExerciseEntityImpl({required this.success, required this.data});

  factory _$CurrentExerciseEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$CurrentExerciseEntityImplFromJson(json);

  @override
  final bool success;
  @override
  final BodyDataEntities data;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'CurrentExerciseEntity(success: $success, data: $data)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'CurrentExerciseEntity'))
      ..add(DiagnosticsProperty('success', success))
      ..add(DiagnosticsProperty('data', data));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CurrentExerciseEntityImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, success, data);

  /// Create a copy of CurrentExerciseEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CurrentExerciseEntityImplCopyWith<_$CurrentExerciseEntityImpl>
      get copyWith => __$$CurrentExerciseEntityImplCopyWithImpl<
          _$CurrentExerciseEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CurrentExerciseEntityImplToJson(
      this,
    );
  }
}

abstract class _CurrentExerciseEntity implements CurrentExerciseEntity {
  factory _CurrentExerciseEntity(
      {required final bool success,
      required final BodyDataEntities data}) = _$CurrentExerciseEntityImpl;

  factory _CurrentExerciseEntity.fromJson(Map<String, dynamic> json) =
      _$CurrentExerciseEntityImpl.fromJson;

  @override
  bool get success;
  @override
  BodyDataEntities get data;

  /// Create a copy of CurrentExerciseEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CurrentExerciseEntityImplCopyWith<_$CurrentExerciseEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
