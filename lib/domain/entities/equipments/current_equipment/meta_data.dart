import 'package:freezed_annotation/freezed_annotation.dart';

part 'meta_data.freezed.dart';
part 'meta_data.g.dart';

@freezed
sealed class MetaCurrentBodyEntities with _$MetaCurrentBodyEntities {
  factory MetaCurrentBodyEntities({
    required int totalPages,
    required int totalExercises,
    required int currentPage,
    String? previousPage,
    String? nextPage,
  }) = _MetaCurrentBodyEntities;

  factory MetaCurrentBodyEntities.fromJson(Map<String, Object?> json) =>
      _$MetaCurrentBodyEntitiesFromJson(json);
}
