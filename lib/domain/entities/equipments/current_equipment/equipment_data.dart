import 'package:freezed_annotation/freezed_annotation.dart';

part 'equipment_data.freezed.dart';
part 'equipment_data.g.dart';

@freezed
sealed class EquipmentDataEntity with _$EquipmentDataEntity {
  factory EquipmentDataEntity({
    required String exerciseId,
    required String name,
    required String gifUrl,
    required List<String> targetMuscles,
    required List<String> bodyParts,
    required List<String> equipments,
    required List<String> secondaryMuscles,
    required List<String> instructions,
  }) = _EquipmentDataEntity;

  factory EquipmentDataEntity.fromJson(Map<String, Object?> json) =>
      _$EquipmentDataEntityFromJson(json);
}
