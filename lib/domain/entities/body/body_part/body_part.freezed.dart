// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'body_part.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BodyPartEntities _$BodyPartEntitiesFromJson(Map<String, dynamic> json) {
  return _BodyPartEntities.fromJson(json);
}

/// @nodoc
mixin _$BodyPartEntities {
  bool get success => throw _privateConstructorUsedError;
  List<BodyPartDataEntities> get data => throw _privateConstructorUsedError;

  /// Serializes this BodyPartEntities to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BodyPartEntities
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BodyPartEntitiesCopyWith<BodyPartEntities> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BodyPartEntitiesCopyWith<$Res> {
  factory $BodyPartEntitiesCopyWith(
          BodyPartEntities value, $Res Function(BodyPartEntities) then) =
      _$BodyPartEntitiesCopyWithImpl<$Res, BodyPartEntities>;
  @useResult
  $Res call({bool success, List<BodyPartDataEntities> data});
}

/// @nodoc
class _$BodyPartEntitiesCopyWithImpl<$Res, $Val extends BodyPartEntities>
    implements $BodyPartEntitiesCopyWith<$Res> {
  _$BodyPartEntitiesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BodyPartEntities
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
              as List<BodyPartDataEntities>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BodyPartEntitiesImplCopyWith<$Res>
    implements $BodyPartEntitiesCopyWith<$Res> {
  factory _$$BodyPartEntitiesImplCopyWith(_$BodyPartEntitiesImpl value,
          $Res Function(_$BodyPartEntitiesImpl) then) =
      __$$BodyPartEntitiesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool success, List<BodyPartDataEntities> data});
}

/// @nodoc
class __$$BodyPartEntitiesImplCopyWithImpl<$Res>
    extends _$BodyPartEntitiesCopyWithImpl<$Res, _$BodyPartEntitiesImpl>
    implements _$$BodyPartEntitiesImplCopyWith<$Res> {
  __$$BodyPartEntitiesImplCopyWithImpl(_$BodyPartEntitiesImpl _value,
      $Res Function(_$BodyPartEntitiesImpl) _then)
      : super(_value, _then);

  /// Create a copy of BodyPartEntities
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? data = null,
  }) {
    return _then(_$BodyPartEntitiesImpl(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<BodyPartDataEntities>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BodyPartEntitiesImpl
    with DiagnosticableTreeMixin
    implements _BodyPartEntities {
  _$BodyPartEntitiesImpl(
      {required this.success, required final List<BodyPartDataEntities> data})
      : _data = data;

  factory _$BodyPartEntitiesImpl.fromJson(Map<String, dynamic> json) =>
      _$$BodyPartEntitiesImplFromJson(json);

  @override
  final bool success;
  final List<BodyPartDataEntities> _data;
  @override
  List<BodyPartDataEntities> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'BodyPartEntities(success: $success, data: $data)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'BodyPartEntities'))
      ..add(DiagnosticsProperty('success', success))
      ..add(DiagnosticsProperty('data', data));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BodyPartEntitiesImpl &&
            (identical(other.success, success) || other.success == success) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, success, const DeepCollectionEquality().hash(_data));

  /// Create a copy of BodyPartEntities
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BodyPartEntitiesImplCopyWith<_$BodyPartEntitiesImpl> get copyWith =>
      __$$BodyPartEntitiesImplCopyWithImpl<_$BodyPartEntitiesImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BodyPartEntitiesImplToJson(
      this,
    );
  }
}

abstract class _BodyPartEntities implements BodyPartEntities {
  factory _BodyPartEntities(
      {required final bool success,
      required final List<BodyPartDataEntities> data}) = _$BodyPartEntitiesImpl;

  factory _BodyPartEntities.fromJson(Map<String, dynamic> json) =
      _$BodyPartEntitiesImpl.fromJson;

  @override
  bool get success;
  @override
  List<BodyPartDataEntities> get data;

  /// Create a copy of BodyPartEntities
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BodyPartEntitiesImplCopyWith<_$BodyPartEntitiesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
