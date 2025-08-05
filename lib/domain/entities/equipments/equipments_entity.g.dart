// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'equipments_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EquipmentsEntityImpl _$$EquipmentsEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$EquipmentsEntityImpl(
      success: json['success'] as bool,
      data: (json['data'] as List<dynamic>)
          .map((e) => EquipmentsDataEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$EquipmentsEntityImplToJson(
        _$EquipmentsEntityImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'data': instance.data,
    };
