import 'dart:async';

import 'package:workout/domain/entities/body/current_body/current_body.dart';

import '../../entities/equipments/current_equipment/current_equipment.dart';

abstract class ICurrentEquipment {
  FutureOr<CurrentEquipmentEntity> fetchCurrentEquipments(String name){
    throw UnimplementedError();
  }

  FutureOr<CurrentEquipmentEntity> fetchEquipmentNextPage(String url){
    throw UnimplementedError();
  }
}



