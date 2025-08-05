import 'dart:async';
import '../../entities/body/body_part/body_part.dart';

abstract class IBody {
  FutureOr<BodyPartEntities> fetchBodyParts();
}