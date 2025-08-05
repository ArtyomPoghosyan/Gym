// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'training_meta.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TrainingMetaImpl _$$TrainingMetaImplFromJson(Map<String, dynamic> json) =>
    _$TrainingMetaImpl(
      totalPages: (json['totalPages'] as num).toInt(),
      totalExercises: (json['totalExercises'] as num).toInt(),
      currentPage: (json['currentPage'] as num).toInt(),
      previousPage: json['previousPage'] as String?,
      nextPage: json['nextPage'] as String?,
    );

Map<String, dynamic> _$$TrainingMetaImplToJson(_$TrainingMetaImpl instance) =>
    <String, dynamic>{
      'totalPages': instance.totalPages,
      'totalExercises': instance.totalExercises,
      'currentPage': instance.currentPage,
      'previousPage': instance.previousPage,
      'nextPage': instance.nextPage,
    };
