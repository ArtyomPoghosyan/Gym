import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'body_part_data.freezed.dart';
part 'body_part_data.g.dart';

@freezed
sealed class BodyPartDataEntities with _$BodyPartDataEntities {
  factory BodyPartDataEntities({
    required String name,
  }) = _BodyPartDataEntities;

  factory BodyPartDataEntities.fromJson(Map<String, Object?> json) => _$BodyPartDataEntitiesFromJson(json);
}