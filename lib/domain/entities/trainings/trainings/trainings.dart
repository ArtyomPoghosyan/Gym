import 'package:freezed_annotation/freezed_annotation.dart';

part 'trainings.freezed.dart';
part 'trainings.g.dart';

@freezed
abstract class TrainingsEntity with _$TrainingsEntity {
  const factory TrainingsEntity({
    required String exerciseId,
    required String name,
    required String gifUrl,
    required List<String> instructions,
    required List<String> targetMuscles,
    required List<String> bodyParts,
    required List<String> equipments,
    required List<String> secondaryMuscles,
  }) = _TrainingsEntity;

  factory TrainingsEntity.fromJson(Map<String, Object?> json) =>
      _$TrainingsEntityFromJson(json);
}
