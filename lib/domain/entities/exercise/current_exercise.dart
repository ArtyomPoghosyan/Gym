import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:workout/domain/entities/body/current_body/body_data.dart';

part 'current_exercise.freezed.dart';
part 'current_exercise.g.dart';

@freezed
abstract class CurrentExerciseEntity with _$CurrentExerciseEntity {
  factory CurrentExerciseEntity({
    required bool success,
    required BodyDataEntities data
}) = _CurrentExerciseEntity;


  factory CurrentExerciseEntity.fromJson(Map<String, Object?> json) => _$CurrentExerciseEntityFromJson(json);
}


