// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_exercise.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CurrentExerciseEntityImpl _$$CurrentExerciseEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$CurrentExerciseEntityImpl(
      success: json['success'] as bool,
      data: BodyDataEntities.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$CurrentExerciseEntityImplToJson(
        _$CurrentExerciseEntityImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'data': instance.data,
    };
