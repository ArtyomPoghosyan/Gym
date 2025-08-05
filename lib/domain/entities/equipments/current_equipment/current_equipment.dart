import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../body/current_body/meta_data.dart';
import 'equipment_data.dart';

part 'current_equipment.freezed.dart';
part 'current_equipment.g.dart';

@freezed
sealed class CurrentEquipmentEntity with _$CurrentEquipmentEntity {
  factory CurrentEquipmentEntity({
    required bool success,
    required MetaCurrentBodyEntities metadata,
    required List<EquipmentDataEntity> data,
  }) = _CurrentEquipmentEntity;

  factory CurrentEquipmentEntity.fromJson(Map<String, Object?> json) =>
      _$CurrentEquipmentEntityFromJson(json);
}
