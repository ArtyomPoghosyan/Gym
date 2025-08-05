import 'dart:async';

import 'package:dio/dio.dart';
import 'package:workout/configs/strings/strings.dart';
import 'package:workout/domain/entities/equipments/equipments_entity.dart';
import 'package:workout/domain/interface/equipments/equipments.dart';

class EquipmentsImpl extends IEquipments {
  final Dio _dio = Dio();

  @override
  FutureOr<EquipmentsEntity> fetchEquipments() async {
    final resp = await _dio.get('$baseUrl/api/v1/equipments');
    return EquipmentsEntity.fromJson(resp.data as Map<String, dynamic>);
  }
}
