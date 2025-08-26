import 'package:flutter/material.dart';
import 'package:workout/configs/strings/strings.dart';
import 'package:workout/presentation/screens/experienced/experienced.dart';
import 'package:workout/presentation/screens/focus/widget/body_parts.dart';
import 'package:workout/presentation/screens/goal/goal.dart';
import 'package:workout/widgets/stepsWidget.dart';

class FocusScreen extends StatefulWidget {
  const FocusScreen({super.key});

  @override
  State<FocusScreen> createState() => _FocusScreenState();
}

class _FocusScreenState extends State<FocusScreen> {
  bool isFilled= false;

  void updateIsFilled(bool val){
    setState(() {
      isFilled=true;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Welcome(
      mainImage: "assets/images/height_men.jpg",
      image: "assets/images/gender.png",
      title: "Which parts do you want to focus",
      extraWidget: BodyParts(onFilledChanged:updateIsFilled),
      navigationWidget:Experienced(), btnText: continueStr, isFilled: isFilled,
    );
  }
}
