// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'body_part_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BodyPartDataEntities _$BodyPartDataEntitiesFromJson(Map<String, dynamic> json) {
  return _BodyPartDataEntities.fromJson(json);
}

/// @nodoc
mixin _$BodyPartDataEntities {
  String get name => throw _privateConstructorUsedError;

  /// Serializes this BodyPartDataEntities to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BodyPartDataEntities
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BodyPartDataEntitiesCopyWith<BodyPartDataEntities> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BodyPartDataEntitiesCopyWith<$Res> {
  factory $BodyPartDataEntitiesCopyWith(BodyPartDataEntities value,
          $Res Function(BodyPartDataEntities) then) =
      _$BodyPartDataEntitiesCopyWithImpl<$Res, BodyPartDataEntities>;
  @useResult
  $Res call({String name});
}

/// @nodoc
class _$BodyPartDataEntitiesCopyWithImpl<$Res,
        $Val extends BodyPartDataEntities>
    implements $BodyPartDataEntitiesCopyWith<$Res> {
  _$BodyPartDataEntitiesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BodyPartDataEntities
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
abstract class _$$BodyPartDataEntitiesImplCopyWith<$Res>
    implements $BodyPartDataEntitiesCopyWith<$Res> {
  factory _$$BodyPartDataEntitiesImplCopyWith(_$BodyPartDataEntitiesImpl value,
          $Res Function(_$BodyPartDataEntitiesImpl) then) =
      __$$BodyPartDataEntitiesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name});
}

/// @nodoc
class __$$BodyPartDataEntitiesImplCopyWithImpl<$Res>
    extends _$BodyPartDataEntitiesCopyWithImpl<$Res, _$BodyPartDataEntitiesImpl>
    implements _$$BodyPartDataEntitiesImplCopyWith<$Res> {
  __$$BodyPartDataEntitiesImplCopyWithImpl(_$BodyPartDataEntitiesImpl _value,
      $Res Function(_$BodyPartDataEntitiesImpl) _then)
      : super(_value, _then);

  /// Create a copy of BodyPartDataEntities
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
  }) {
    return _then(_$BodyPartDataEntitiesImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BodyPartDataEntitiesImpl
    with DiagnosticableTreeMixin
    implements _BodyPartDataEntities {
  _$BodyPartDataEntitiesImpl({required this.name});

  factory _$BodyPartDataEntitiesImpl.fromJson(Map<String, dynamic> json) =>
      _$$BodyPartDataEntitiesImplFromJson(json);

  @override
  final String name;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'BodyPartDataEntities(name: $name)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'BodyPartDataEntities'))
      ..add(DiagnosticsProperty('name', name));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BodyPartDataEntitiesImpl &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name);

  /// Create a copy of BodyPartDataEntities
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BodyPartDataEntitiesImplCopyWith<_$BodyPartDataEntitiesImpl>
      get copyWith =>
          __$$BodyPartDataEntitiesImplCopyWithImpl<_$BodyPartDataEntitiesImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BodyPartDataEntitiesImplToJson(
      this,
    );
  }
}

abstract class _BodyPartDataEntities implements BodyPartDataEntities {
  factory _BodyPartDataEntities({required final String name}) =
      _$BodyPartDataEntitiesImpl;

  factory _BodyPartDataEntities.fromJson(Map<String, dynamic> json) =
      _$BodyPartDataEntitiesImpl.fromJson;

  @override
  String get name;

  /// Create a copy of BodyPartDataEntities
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BodyPartDataEntitiesImplCopyWith<_$BodyPartDataEntitiesImpl>
      get copyWith => throw _privateConstructorUsedError;
}
