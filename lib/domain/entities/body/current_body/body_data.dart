import 'package:freezed_annotation/freezed_annotation.dart';

part 'body_data.freezed.dart';
part 'body_data.g.dart';

@freezed
sealed class BodyDataEntities with _$BodyDataEntities {
  factory BodyDataEntities({
    required String exerciseId,
    required String name,
    required String gifUrl,
    required List<String> targetMuscles,
    required List<String> bodyParts,
    required List<String> equipments,
    required List<String> secondaryMuscles,
    required List<String> instructions,
  }) = _BodyDataEntities;

  factory BodyDataEntities.fromJson(Map<String, Object?> json) =>
      _$BodyDataEntitiesFromJson(json);
}
