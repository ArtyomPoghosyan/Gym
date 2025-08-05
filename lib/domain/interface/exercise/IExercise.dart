import 'dart:async';

import 'package:workout/domain/entities/exercise/current_exercise.dart';

abstract class IExercise {
  FutureOr<CurrentExerciseEntity> fetchCurrentExercise(String exerciseId);
}