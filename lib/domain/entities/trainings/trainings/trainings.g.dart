// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trainings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TrainingsEntityImpl _$$TrainingsEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$TrainingsEntityImpl(
      exerciseId: json['exerciseId'] as String,
      name: json['name'] as String,
      gifUrl: json['gifUrl'] as String,
      instructions: (json['instructions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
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
    );

Map<String, dynamic> _$$TrainingsEntityImplToJson(
        _$TrainingsEntityImpl instance) =>
    <String, dynamic>{
      'exerciseId': instance.exerciseId,
      'name': instance.name,
      'gifUrl': instance.gifUrl,
      'instructions': instance.instructions,
      'targetMuscles': instance.targetMuscles,
      'bodyParts': instance.bodyParts,
      'equipments': instance.equipments,
      'secondaryMuscles': instance.secondaryMuscles,
    };
