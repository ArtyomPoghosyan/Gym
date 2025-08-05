// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meta_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MetaCurrentBodyEntitiesImpl _$$MetaCurrentBodyEntitiesImplFromJson(
        Map<String, dynamic> json) =>
    _$MetaCurrentBodyEntitiesImpl(
      totalPages: (json['totalPages'] as num).toInt(),
      totalExercises: (json['totalExercises'] as num).toInt(),
      currentPage: (json['currentPage'] as num).toInt(),
      previousPage: json['previousPage'] as String?,
      nextPage: json['nextPage'] as String?,
    );

Map<String, dynamic> _$$MetaCurrentBodyEntitiesImplToJson(
        _$MetaCurrentBodyEntitiesImpl instance) =>
    <String, dynamic>{
      'totalPages': instance.totalPages,
      'totalExercises': instance.totalExercises,
      'currentPage': instance.currentPage,
      'previousPage': instance.previousPage,
      'nextPage': instance.nextPage,
    };
