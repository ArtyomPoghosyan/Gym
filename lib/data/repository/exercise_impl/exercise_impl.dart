import 'dart:async';

import 'package:dio/dio.dart';
import 'package:workout/configs/strings/strings.dart';
import 'package:workout/domain/entities/exercise/current_exercise.dart';
import 'package:workout/domain/interface/exercise/IExercise.dart';

class ExerciseImpl extends IExercise {
  final Dio _dio = Dio();

  @override
  FutureOr<CurrentExerciseEntity> fetchCurrentExercise(String exerciseId) async {
    try {
      final resp = await _dio.get('$baseUrl/api/v1/exercises/$exerciseId');
      return CurrentExerciseEntity.fromJson(resp.data as Map<String, dynamic>);
    } catch (e, stackTrace) {
      print('Error fetching exercise: $e');
      print(stackTrace);
      rethrow;
    }
  }
}
