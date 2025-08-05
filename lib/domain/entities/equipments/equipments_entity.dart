import 'package:freezed_annotation/freezed_annotation.dart';

import 'equipment_data.dart';

part 'equipments_entity.freezed.dart';

part 'equipments_entity.g.dart';

@freezed
abstract class EquipmentsEntity with _$EquipmentsEntity {
  factory EquipmentsEntity({
    required bool success,
    required List<EquipmentsDataEntity> data,
  }) = _EquipmentsEntity;

  factory EquipmentsEntity.fromJson(Map<String, Object?> json) =>
      _$EquipmentsEntityFromJson(json);
}
