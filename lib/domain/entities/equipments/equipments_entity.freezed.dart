// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'equipments_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

EquipmentsEntity _$EquipmentsEntityFromJson(Map<String, dynamic> json) {
  return _EquipmentsEntity.fromJson(json);
}

/// @nodoc
mixin _$EquipmentsEntity {
  bool get success => throw _privateConstructorUsedError;
  List<EquipmentsDataEntity> get data => throw _privateConstructorUsedError;

  /// Serializes this EquipmentsEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EquipmentsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EquipmentsEntityCopyWith<EquipmentsEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EquipmentsEntityCopyWith<$Res> {
  factory $EquipmentsEntityCopyWith(
          EquipmentsEntity value, $Res Function(EquipmentsEntity) then) =
      _$EquipmentsEntityCopyWithImpl<$Res, EquipmentsEntity>;
  @useResult
  $Res call({bool success, List<EquipmentsDataEntity> data});
}

/// @nodoc
class _$EquipmentsEntityCopyWithImpl<$Res, $Val extends EquipmentsEntity>
    implements $EquipmentsEntityCopyWith<$Res> {
  _$EquipmentsEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EquipmentsEntity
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
              as List<EquipmentsDataEntity>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EquipmentsEntityImplCopyWith<$Res>
    implements $EquipmentsEntityCopyWith<$Res> {
  factory _$$EquipmentsEntityImplCopyWith(_$EquipmentsEntityImpl value,
          $Res Function(_$EquipmentsEntityImpl) then) =
      __$$EquipmentsEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool success, List<EquipmentsDataEntity> data});
}

/// @nodoc
class __$$EquipmentsEntityImplCopyWithImpl<$Res>
    extends _$EquipmentsEntityCopyWithImpl<$Res, _$EquipmentsEntityImpl>
    implements _$$EquipmentsEntityImplCopyWith<$Res> {
  __$$EquipmentsEntityImplCopyWithImpl(_$EquipmentsEntityImpl _value,
      $Res Function(_$EquipmentsEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of EquipmentsEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? data = null,
  }) {
    return _then(_$EquipmentsEntityImpl(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<EquipmentsDataEntity>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EquipmentsEntityImpl implements _EquipmentsEntity {
  _$EquipmentsEntityImpl(
      {required this.success, required final List<EquipmentsDataEntity> data})
      : _data = data;

  factory _$EquipmentsEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$EquipmentsEntityImplFromJson(json);

  @override
  final bool success;
  final List<EquipmentsDataEntity> _data;
  @override
  List<EquipmentsDataEntity> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'EquipmentsEntity(success: $success, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EquipmentsEntityImpl &&
            (identical(other.success, success) || other.success == success) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, success, const DeepCollectionEquality().hash(_data));

  /// Create a copy of EquipmentsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EquipmentsEntityImplCopyWith<_$EquipmentsEntityImpl> get copyWith =>
      __$$EquipmentsEntityImplCopyWithImpl<_$EquipmentsEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EquipmentsEntityImplToJson(
      this,
    );
  }
}

abstract class _EquipmentsEntity implements EquipmentsEntity {
  factory _EquipmentsEntity(
      {required final bool success,
      required final List<EquipmentsDataEntity> data}) = _$EquipmentsEntityImpl;

  factory _EquipmentsEntity.fromJson(Map<String, dynamic> json) =
      _$EquipmentsEntityImpl.fromJson;

  @override
  bool get success;
  @override
  List<EquipmentsDataEntity> get data;

  /// Create a copy of EquipmentsEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EquipmentsEntityImplCopyWith<_$EquipmentsEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
