import 'dart:async';

import '../../entities/trainings/training_response/training_response.dart';
import '../../entities/trainings/trainings/trainings.dart';

abstract class ITrainings {
  FutureOr<TrainingResponseEntity> fetchTraining ();
}