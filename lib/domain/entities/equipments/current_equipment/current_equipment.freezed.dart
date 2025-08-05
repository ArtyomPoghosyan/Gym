// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'current_equipment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CurrentEquipmentEntity _$CurrentEquipmentEntityFromJson(
    Map<String, dynamic> json) {
  return _CurrentEquipmentEntity.fromJson(json);
}

/// @nodoc
mixin _$CurrentEquipmentEntity {
  bool get success => throw _privateConstructorUsedError;
  MetaCurrentBodyEntities get metadata => throw _privateConstructorUsedError;
  List<EquipmentDataEntity> get data => throw _privateConstructorUsedError;

  /// Serializes this CurrentEquipmentEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CurrentEquipmentEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CurrentEquipmentEntityCopyWith<CurrentEquipmentEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CurrentEquipmentEntityCopyWith<$Res> {
  factory $CurrentEquipmentEntityCopyWith(CurrentEquipmentEntity value,
          $Res Function(CurrentEquipmentEntity) then) =
      _$CurrentEquipmentEntityCopyWithImpl<$Res, CurrentEquipmentEntity>;
  @useResult
  $Res call(
      {bool success,
      MetaCurrentBodyEntities metadata,
      List<EquipmentDataEntity> data});

  $MetaCurrentBodyEntitiesCopyWith<$Res> get metadata;
}

/// @nodoc
class _$CurrentEquipmentEntityCopyWithImpl<$Res,
        $Val extends CurrentEquipmentEntity>
    implements $CurrentEquipmentEntityCopyWith<$Res> {
  _$CurrentEquipmentEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CurrentEquipmentEntity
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
              as MetaCurrentBodyEntities,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<EquipmentDataEntity>,
    ) as $Val);
  }

  /// Create a copy of CurrentEquipmentEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MetaCurrentBodyEntitiesCopyWith<$Res> get metadata {
    return $MetaCurrentBodyEntitiesCopyWith<$Res>(_value.metadata, (value) {
      return _then(_value.copyWith(metadata: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CurrentEquipmentEntityImplCopyWith<$Res>
    implements $CurrentEquipmentEntityCopyWith<$Res> {
  factory _$$CurrentEquipmentEntityImplCopyWith(
          _$CurrentEquipmentEntityImpl value,
          $Res Function(_$CurrentEquipmentEntityImpl) then) =
      __$$CurrentEquipmentEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool success,
      MetaCurrentBodyEntities metadata,
      List<EquipmentDataEntity> data});

  @override
  $MetaCurrentBodyEntitiesCopyWith<$Res> get metadata;
}

/// @nodoc
class __$$CurrentEquipmentEntityImplCopyWithImpl<$Res>
    extends _$CurrentEquipmentEntityCopyWithImpl<$Res,
        _$CurrentEquipmentEntityImpl>
    implements _$$CurrentEquipmentEntityImplCopyWith<$Res> {
  __$$CurrentEquipmentEntityImplCopyWithImpl(
      _$CurrentEquipmentEntityImpl _value,
      $Res Function(_$CurrentEquipmentEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of CurrentEquipmentEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? metadata = null,
    Object? data = null,
  }) {
    return _then(_$CurrentEquipmentEntityImpl(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      metadata: null == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as MetaCurrentBodyEntities,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<EquipmentDataEntity>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CurrentEquipmentEntityImpl
    with DiagnosticableTreeMixin
    implements _CurrentEquipmentEntity {
  _$CurrentEquipmentEntityImpl(
      {required this.success,
      required this.metadata,
      required final List<EquipmentDataEntity> data})
      : _data = data;

  factory _$CurrentEquipmentEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$CurrentEquipmentEntityImplFromJson(json);

  @override
  final bool success;
  @override
  final MetaCurrentBodyEntities metadata;
  final List<EquipmentDataEntity> _data;
  @override
  List<EquipmentDataEntity> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'CurrentEquipmentEntity(success: $success, metadata: $metadata, data: $data)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'CurrentEquipmentEntity'))
      ..add(DiagnosticsProperty('success', success))
      ..add(DiagnosticsProperty('metadata', metadata))
      ..add(DiagnosticsProperty('data', data));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CurrentEquipmentEntityImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.metadata, metadata) ||
                other.metadata == metadata) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, success, metadata,
      const DeepCollectionEquality().hash(_data));

  /// Create a copy of CurrentEquipmentEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CurrentEquipmentEntityImplCopyWith<_$CurrentEquipmentEntityImpl>
      get copyWith => __$$CurrentEquipmentEntityImplCopyWithImpl<
          _$CurrentEquipmentEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CurrentEquipmentEntityImplToJson(
      this,
    );
  }
}

abstract class _CurrentEquipmentEntity implements CurrentEquipmentEntity {
  factory _CurrentEquipmentEntity(
          {required final bool success,
          required final MetaCurrentBodyEntities metadata,
          required final List<EquipmentDataEntity> data}) =
      _$CurrentEquipmentEntityImpl;

  factory _CurrentEquipmentEntity.fromJson(Map<String, dynamic> json) =
      _$CurrentEquipmentEntityImpl.fromJson;

  @override
  bool get success;
  @override
  MetaCurrentBodyEntities get metadata;
  @override
  List<EquipmentDataEntity> get data;

  /// Create a copy of CurrentEquipmentEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CurrentEquipmentEntityImplCopyWith<_$CurrentEquipmentEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
