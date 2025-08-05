// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_equipment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CurrentEquipmentEntityImpl _$$CurrentEquipmentEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$CurrentEquipmentEntityImpl(
      success: json['success'] as bool,
      metadata: MetaCurrentBodyEntities.fromJson(
          json['metadata'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>)
          .map((e) => EquipmentDataEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$CurrentEquipmentEntityImplToJson(
        _$CurrentEquipmentEntityImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'metadata': instance.metadata,
      'data': instance.data,
    };
