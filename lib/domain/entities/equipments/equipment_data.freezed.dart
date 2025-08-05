// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'equipment_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

EquipmentsDataEntity _$EquipmentsDataEntityFromJson(Map<String, dynamic> json) {
  return _EquipmentsDataEntity.fromJson(json);
}

/// @nodoc
mixin _$EquipmentsDataEntity {
  String get name => throw _privateConstructorUsedError;

  /// Serializes this EquipmentsDataEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EquipmentsDataEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EquipmentsDataEntityCopyWith<EquipmentsDataEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EquipmentsDataEntityCopyWith<$Res> {
  factory $EquipmentsDataEntityCopyWith(EquipmentsDataEntity value,
          $Res Function(EquipmentsDataEntity) then) =
      _$EquipmentsDataEntityCopyWithImpl<$Res, EquipmentsDataEntity>;
  @useResult
  $Res call({String name});
}

/// @nodoc
class _$EquipmentsDataEntityCopyWithImpl<$Res,
        $Val extends EquipmentsDataEntity>
    implements $EquipmentsDataEntityCopyWith<$Res> {
  _$EquipmentsDataEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EquipmentsDataEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EquipmentsDataEntityImplCopyWith<$Res>
    implements $EquipmentsDataEntityCopyWith<$Res> {
  factory _$$EquipmentsDataEntityImplCopyWith(_$EquipmentsDataEntityImpl value,
          $Res Function(_$EquipmentsDataEntityImpl) then) =
      __$$EquipmentsDataEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name});
}

/// @nodoc
class __$$EquipmentsDataEntityImplCopyWithImpl<$Res>
    extends _$EquipmentsDataEntityCopyWithImpl<$Res, _$EquipmentsDataEntityImpl>
    implements _$$EquipmentsDataEntityImplCopyWith<$Res> {
  __$$EquipmentsDataEntityImplCopyWithImpl(_$EquipmentsDataEntityImpl _value,
      $Res Function(_$EquipmentsDataEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of EquipmentsDataEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
  }) {
    return _then(_$EquipmentsDataEntityImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EquipmentsDataEntityImpl implements _EquipmentsDataEntity {
  _$EquipmentsDataEntityImpl({required this.name});

  factory _$EquipmentsDataEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$EquipmentsDataEntityImplFromJson(json);

  @override
  final String name;

  @override
  String toString() {
    return 'EquipmentsDataEntity(name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EquipmentsDataEntityImpl &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name);

  /// Create a copy of EquipmentsDataEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EquipmentsDataEntityImplCopyWith<_$EquipmentsDataEntityImpl>
      get copyWith =>
          __$$EquipmentsDataEntityImplCopyWithImpl<_$EquipmentsDataEntityImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EquipmentsDataEntityImplToJson(
      this,
    );
  }
}

abstract class _EquipmentsDataEntity implements EquipmentsDataEntity {
  factory _EquipmentsDataEntity({required final String name}) =
      _$EquipmentsDataEntityImpl;

  factory _EquipmentsDataEntity.fromJson(Map<String, dynamic> json) =
      _$EquipmentsDataEntityImpl.fromJson;

  @override
  String get name;

  /// Create a copy of EquipmentsDataEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EquipmentsDataEntityImplCopyWith<_$EquipmentsDataEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
