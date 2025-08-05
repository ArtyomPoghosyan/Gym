// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_part.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BodyPartEntitiesImpl _$$BodyPartEntitiesImplFromJson(
        Map<String, dynamic> json) =>
    _$BodyPartEntitiesImpl(
      success: json['success'] as bool,
      data: (json['data'] as List<dynamic>)
          .map((e) => BodyPartDataEntities.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$BodyPartEntitiesImplToJson(
        _$BodyPartEntitiesImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'data': instance.data,
    };
