import 'package:freezed_annotation/freezed_annotation.dart';

import '../training_meta/training_meta.dart';
import '../trainings/trainings.dart';

part 'training_response.freezed.dart';
part 'training_response.g.dart';

@freezed
class TrainingResponseEntity with _$TrainingResponseEntity {
  const factory TrainingResponseEntity({
    required bool success,
    required TrainingMeta metadata,
    required List<TrainingsEntity> data,
  }) = _TrainingResponseEntity;

  factory TrainingResponseEntity.fromJson(Map<String, Object?> json) =>
      _$TrainingResponseEntityFromJson(json);
}
