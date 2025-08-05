import 'package:freezed_annotation/freezed_annotation.dart';

part 'equipment_data.freezed.dart';
part 'equipment_data.g.dart';

@freezed
abstract class EquipmentsDataEntity with _$EquipmentsDataEntity {
  factory EquipmentsDataEntity({
    required String name,
  }) = _EquipmentsDataEntity;

  factory EquipmentsDataEntity.fromJson(Map<String, Object?> json) =>
      _$EquipmentsDataEntityFromJson(json);
}
