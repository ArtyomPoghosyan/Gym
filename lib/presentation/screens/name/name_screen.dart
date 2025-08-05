import 'package:flutter/material.dart';
import 'package:workout/configs/strings/strings.dart';
import 'package:workout/presentation/screens/name/widget/name_widget.dart';
// import 'package:workout/presentation/user_info/user_info.dart';
import 'package:workout/widgets/stepsWidget.dart';

// import '../../user_info/widget/user_widget.dart';
import '../user_info/user_info.dart';


class NameScreen extends StatefulWidget {
  const NameScreen({super.key});

  @override
  State<NameScreen> createState() => _NameScreenState();
}

class _NameScreenState extends State<NameScreen> {
  @override
  Widget build(BuildContext context) {
    return const Welcome(mainImage: "assets/images/height_men.jpg",
      image: "assets/images/gender.png",
      title: "What equipments do you have?",
      extraWidget: NameWidget(),
      // isFinish: true,
      navigationWidget: UserInfo(),
      btnText: finishStr,
    );
  }
}
