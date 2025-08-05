import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../body_part_data/body_part_data.dart';
import 'body_data.dart';
import 'meta_data.dart';

part 'current_body.freezed.dart';
part 'current_body.g.dart';

@freezed
sealed class CurrentBodyEntities with _$CurrentBodyEntities {
  factory CurrentBodyEntities({
    required bool success,
    required MetaCurrentBodyEntities metadata,
    required List<BodyDataEntities> data,
  }) = _CurrentBodyEntities;

  factory CurrentBodyEntities.fromJson(Map<String, Object?> json) => _$CurrentBodyEntitiesFromJson(json);
}