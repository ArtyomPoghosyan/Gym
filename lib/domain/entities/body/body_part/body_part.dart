import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../body_part_data/body_part_data.dart';

part 'body_part.freezed.dart';
part 'body_part.g.dart';

@freezed
sealed class BodyPartEntities with _$BodyPartEntities {
  factory BodyPartEntities({
    required bool success,
    required List<BodyPartDataEntities> data,
}) = _BodyPartEntities;

  factory BodyPartEntities.fromJson(Map<String, Object?> json) => _$BodyPartEntitiesFromJson(json);
}
