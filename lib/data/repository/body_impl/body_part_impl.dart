import 'dart:async';

import 'package:dio/dio.dart';
import 'package:workout/configs/strings/strings.dart';
import 'package:workout/domain/interface/IBody/ICurrentBodyPart.dart';

import '../../../domain/entities/body/current_body/current_body.dart';

class BodyPartImpl extends ICurrentbodypart {
  final Dio _dio = Dio();

  @override
  FutureOr<CurrentBodyEntities> fetchCurrentBodyPart(String bodyPart) async {
    final resp =
        await _dio.get('$baseUrl/api/v1/bodyparts/$bodyPart/exercises');
    print(resp);
    return CurrentBodyEntities.fromJson(resp.data as Map<String,dynamic>);
  }
}
