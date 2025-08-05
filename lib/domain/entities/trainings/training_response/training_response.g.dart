// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'training_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TrainingResponseEntityImpl _$$TrainingResponseEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$TrainingResponseEntityImpl(
      success: json['success'] as bool,
      metadata: TrainingMeta.fromJson(json['metadata'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>)
          .map((e) => TrainingsEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$TrainingResponseEntityImplToJson(
        _$TrainingResponseEntityImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'metadata': instance.metadata,
      'data': instance.data,
    };
