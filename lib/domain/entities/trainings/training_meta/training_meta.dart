import 'package:freezed_annotation/freezed_annotation.dart';

part 'training_meta.freezed.dart';
part 'training_meta.g.dart';

@freezed
class TrainingMeta with _$TrainingMeta {
  const factory TrainingMeta({
    required int totalPages,
    required int totalExercises,
    required int currentPage,
    String? previousPage,
    String? nextPage,
  }) = _TrainingMeta;

  factory TrainingMeta.fromJson(Map<String, Object?> json) =>
      _$TrainingMetaFromJson(json);
}
