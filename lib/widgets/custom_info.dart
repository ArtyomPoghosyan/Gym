import 'package:workout/services/hive_helper/hive.dart';

class CustomInfo {
  static handleCustomInfo (String info,dynamic value) {
    final hasInfo = HiveHelper.gymBox.containsKey(info);
    if(!hasInfo ){
      HiveHelper.gymBox.put(info, value);
    }
  }
}