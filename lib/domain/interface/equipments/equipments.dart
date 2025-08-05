import 'dart:async';

import '../../entities/equipments/equipments_entity.dart';

abstract class IEquipments {
  FutureOr<EquipmentsEntity> fetchEquipments();
}