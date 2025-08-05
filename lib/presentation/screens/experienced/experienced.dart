import 'package:flutter/material.dart';
import 'package:workout/presentation/screens/equipments/equipment_screen.dart';
import 'package:workout/presentation/screens/user_info/user_info.dart';
import 'package:workout/widgets/list_Tile_Card.dart';
import 'package:workout/widgets/stepsWidget.dart';

import '../../../configs/arr/arr.dart';
import '../../../configs/strings/strings.dart';
import 'widget/experiance_widget.dart';

class Experienced extends StatefulWidget {
  const Experienced({super.key});

  @override
  State<Experienced> createState() => _ExperiencedState();
}
class _ExperiencedState extends State<Experienced> {
  @override
  Widget build(BuildContext context) {
    return Welcome(
      mainImage: "assets/images/height_men.jpg",
      image: "assets/images/gender.png",
      title: "How experiences are you with fitness",
      extraWidget: ListTileCard(listItem: experiencedList, isExperienced: true,),btnText: continueStr,
      navigationWidget: UserInfo(),
    );
  }
}
