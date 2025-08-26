import 'dart:async';

import 'package:dio/dio.dart';
import 'package:workout/configs/strings/strings.dart';
import 'package:workout/domain/entities/body/body_part/body_part.dart';
import 'package:workout/domain/interface/IBody/iBody.dart';
import 'package:workout/services/dio_client.dart';


class BodyImpl extends IBody {
  final Dio _dio = DioClient.createDio();

  @override
  FutureOr<BodyPartEntities> fetchBodyParts() async {
    final resp =  await _dio.get('/api/v1/bodyparts');
    return  BodyPartEntities.fromJson(resp.data as Map<String,dynamic>) ;
  }
}
