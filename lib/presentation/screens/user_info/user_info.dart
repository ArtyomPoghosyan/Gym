import 'package:flutter/cupertino.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:workout/presentation/screens/body/body_parts.dart';
import 'package:workout/presentation/screens/trainings/training.dart';
import 'package:workout/presentation/screens/user_info/widget/user_widget.dart';
// import 'package:workout/presentation/user_info/widget/user_widget.dart';
import 'package:workout/widgets/stepsWidget.dart';

import '../../../configs/strings/strings.dart';
// import '../../configs/strings/strings.dart';

class UserInfo extends StatelessWidget {
  const UserInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Hive.box("gym");
    final username= user.get('name');
    return Welcome(
      image: "assets/images/gender.png",
      title: username != null ? user.get('name') : "User",
      extraWidget: UserWidget(),
      // isFinish: true,
      navigationWidget: BodyPartsScreen(),
      btnText: finishStr,
      mainImage: "assets/images/height_men.jpg", isFilled: true,
    );
  }
}
