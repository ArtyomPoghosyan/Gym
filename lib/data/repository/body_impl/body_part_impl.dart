import 'dart:async';

import 'package:dio/dio.dart';
import 'package:workout/domain/interface/IBody/ICurrentBodyPart.dart';
import 'package:workout/services/dio_client.dart';

import '../../../domain/entities/body/current_body/current_body.dart';

class BodyPartImpl extends ICurrentbodypart {
  final Dio _dio = DioClient.createDio();

  @override
  FutureOr<CurrentBodyEntities> fetchCurrentBodyPart(
      String bodyPart, int page) async {
    final resp = await _dio
        .get('/api/v1/bodyparts/$bodyPart/exercises?offset=0&limit=6');
    return CurrentBodyEntities.fromJson(resp.data as Map<String, dynamic>);
  }

  FutureOr<CurrentBodyEntities> fetchNextPage(String url) async {
    final resp = await _dio.get(url);
    return CurrentBodyEntities.fromJson(resp.data as Map<String, dynamic>);
  }
}
