import 'dart:async';

import 'package:dio/dio.dart';
import 'package:workout/configs/strings/strings.dart';
import 'package:workout/domain/interface/equipments/current_equipment.dart';
import 'package:workout/services/dio_client.dart';

import '../../../domain/entities/equipments/current_equipment/current_equipment.dart';

class CurrentequipmentImpl extends ICurrentEquipment {
  // final Dio _dio = Dio();
  final Dio _dio = DioClient.createDio();

  @override
  FutureOr<CurrentEquipmentEntity> fetchCurrentEquipments(String name) async {
    // final resp = await _dio.get('$baseUrl/api/v1/equipments/$name/exercises?offset=0&limit=2');
    final resp = await _dio.get('/api/v1/equipments/$name/exercises?offset=0&limit=2');
    return CurrentEquipmentEntity.fromJson(resp.data as Map<String, dynamic>);
    throw UnimplementedError();
  }

  @override
  FutureOr<CurrentEquipmentEntity> fetchEquipmentNextPage(String url) async {
    final resp = await _dio.get(url);

    return CurrentEquipmentEntity.fromJson(resp.data as Map<String, dynamic>);
  }
}
