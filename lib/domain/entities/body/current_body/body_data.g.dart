// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BodyDataEntitiesImpl _$$BodyDataEntitiesImplFromJson(
        Map<String, dynamic> json) =>
    _$BodyDataEntitiesImpl(
      exerciseId: json['exerciseId'] as String,
      name: json['name'] as String,
      gifUrl: json['gifUrl'] as String,
      targetMuscles: (json['targetMuscles'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      bodyParts:
          (json['bodyParts'] as List<dynamic>).map((e) => e as String).toList(),
      equipments: (json['equipments'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      secondaryMuscles: (json['secondaryMuscles'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      instructions: (json['instructions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$BodyDataEntitiesImplToJson(
        _$BodyDataEntitiesImpl instance) =>
    <String, dynamic>{
      'exerciseId': instance.exerciseId,
      'name': instance.name,
      'gifUrl': instance.gifUrl,
      'targetMuscles': instance.targetMuscles,
      'bodyParts': instance.bodyParts,
      'equipments': instance.equipments,
      'secondaryMuscles': instance.secondaryMuscles,
      'instructions': instance.instructions,
    };
