// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'training_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TrainingResponseEntity _$TrainingResponseEntityFromJson(
    Map<String, dynamic> json) {
  return _TrainingResponseEntity.fromJson(json);
}

/// @nodoc
mixin _$TrainingResponseEntity {
  bool get success => throw _privateConstructorUsedError;
  TrainingMeta get metadata => throw _privateConstructorUsedError;
  List<TrainingsEntity> get data => throw _privateConstructorUsedError;

  /// Serializes this TrainingResponseEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TrainingResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TrainingResponseEntityCopyWith<TrainingResponseEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TrainingResponseEntityCopyWith<$Res> {
  factory $TrainingResponseEntityCopyWith(TrainingResponseEntity value,
          $Res Function(TrainingResponseEntity) then) =
      _$TrainingResponseEntityCopyWithImpl<$Res, TrainingResponseEntity>;
  @useResult
  $Res call({bool success, TrainingMeta metadata, List<TrainingsEntity> data});

  $TrainingMetaCopyWith<$Res> get metadata;
}

/// @nodoc
class _$TrainingResponseEntityCopyWithImpl<$Res,
        $Val extends TrainingResponseEntity>
    implements $TrainingResponseEntityCopyWith<$Res> {
  _$TrainingResponseEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TrainingResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? metadata = null,
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      metadata: null == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as TrainingMeta,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<TrainingsEntity>,
    ) as $Val);
  }

  /// Create a copy of TrainingResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TrainingMetaCopyWith<$Res> get metadata {
    return $TrainingMetaCopyWith<$Res>(_value.metadata, (value) {
      return _then(_value.copyWith(metadata: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TrainingResponseEntityImplCopyWith<$Res>
    implements $TrainingResponseEntityCopyWith<$Res> {
  factory _$$TrainingResponseEntityImplCopyWith(
          _$TrainingResponseEntityImpl value,
          $Res Function(_$TrainingResponseEntityImpl) then) =
      __$$TrainingResponseEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool success, TrainingMeta metadata, List<TrainingsEntity> data});

  @override
  $TrainingMetaCopyWith<$Res> get metadata;
}

/// @nodoc
class __$$TrainingResponseEntityImplCopyWithImpl<$Res>
    extends _$TrainingResponseEntityCopyWithImpl<$Res,
        _$TrainingResponseEntityImpl>
    implements _$$TrainingResponseEntityImplCopyWith<$Res> {
  __$$TrainingResponseEntityImplCopyWithImpl(
      _$TrainingResponseEntityImpl _value,
      $Res Function(_$TrainingResponseEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of TrainingResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? metadata = null,
    Object? data = null,
  }) {
    return _then(_$TrainingResponseEntityImpl(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      metadata: null == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as TrainingMeta,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<TrainingsEntity>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TrainingResponseEntityImpl implements _TrainingResponseEntity {
  const _$TrainingResponseEntityImpl(
      {required this.success,
      required this.metadata,
      required final List<TrainingsEntity> data})
      : _data = data;

  factory _$TrainingResponseEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$TrainingResponseEntityImplFromJson(json);

  @override
  final bool success;
  @override
  final TrainingMeta metadata;
  final List<TrainingsEntity> _data;
  @override
  List<TrainingsEntity> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'TrainingResponseEntity(success: $success, metadata: $metadata, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrainingResponseEntityImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.metadata, metadata) ||
                other.metadata == metadata) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, success, metadata,
      const DeepCollectionEquality().hash(_data));

  /// Create a copy of TrainingResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TrainingResponseEntityImplCopyWith<_$TrainingResponseEntityImpl>
      get copyWith => __$$TrainingResponseEntityImplCopyWithImpl<
          _$TrainingResponseEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TrainingResponseEntityImplToJson(
      this,
    );
  }
}

abstract class _TrainingResponseEntity implements TrainingResponseEntity {
  const factory _TrainingResponseEntity(
          {required final bool success,
          required final TrainingMeta metadata,
          required final List<TrainingsEntity> data}) =
      _$TrainingResponseEntityImpl;

  factory _TrainingResponseEntity.fromJson(Map<String, dynamic> json) =
      _$TrainingResponseEntityImpl.fromJson;

  @override
  bool get success;
  @override
  TrainingMeta get metadata;
  @override
  List<TrainingsEntity> get data;

  /// Create a copy of TrainingResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TrainingResponseEntityImplCopyWith<_$TrainingResponseEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
