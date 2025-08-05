// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CurrentBodyEntitiesImpl _$$CurrentBodyEntitiesImplFromJson(
        Map<String, dynamic> json) =>
    _$CurrentBodyEntitiesImpl(
      success: json['success'] as bool,
      metadata: MetaCurrentBodyEntities.fromJson(
          json['metadata'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>)
          .map((e) => BodyDataEntities.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$CurrentBodyEntitiesImplToJson(
        _$CurrentBodyEntitiesImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'metadata': instance.metadata,
      'data': instance.data,
    };
