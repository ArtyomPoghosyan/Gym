import 'package:flutter/material.dart';
import 'package:workout/configs/strings/strings.dart';
import 'package:workout/presentation/screens/age/widget/current_age.dart';
import 'package:workout/presentation/screens/goal/goal.dart';

import '../../../widgets/stepsWidget.dart';

class AgeScreen extends StatefulWidget {
  @override
  _AgeScreenState createState() => _AgeScreenState();
}

class _AgeScreenState extends State<AgeScreen> {
  int currentAge = 30;
  bool isFilled = false;

  @override
  Widget build(BuildContext context) {
    print(this.currentAge);
    return Welcome(
      mainImage: "assets/images/height_men.jpg",
      title: "How old are you",
      image: "assets/images/birthday-cake.png",
      extraWidget: CurrentAge(
        currentAge: currentAge,
        onAgeChanged: (int value) {
          setState(() {
            isFilled = true;
            currentAge = value;
          });
        },
      ),
      navigationWidget: const Goal(),
      btnText: continueStr,
      isFilled: isFilled,
    );
  }
}
