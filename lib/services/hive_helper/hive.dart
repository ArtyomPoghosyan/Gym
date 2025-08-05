import 'package:hive_flutter/adapters.dart';

class HiveHelper {
  static Box<dynamic> get gymBox => Hive.box("gym");

}