import 'dart:async';

import 'package:dio/dio.dart';
import 'package:workout/domain/interface/trainings/ITrainings.dart';

import '../../../configs/strings/strings.dart';
import '../../../domain/entities/trainings/training_response/training_response.dart';
import '../../../domain/entities/trainings/trainings/trainings.dart';

class TrainingsImpl extends ITrainings {
  final Dio _dio = Dio();

  @override
  FutureOr<TrainingResponseEntity> fetchTraining() async {
    final resp = await _dio.get('$baseUrl/api/v1/exercises');
    return TrainingResponseEntity.fromJson(resp.data as Map<String,dynamic>);
  }
}
