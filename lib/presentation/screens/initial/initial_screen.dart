import 'package:flutter/material.dart';
import 'package:workout/presentation/screens/gender-selection/gender_selector.dart';
import 'package:workout/widgets/stepsWidget.dart';

import '../../../configs/strings/strings.dart';

class InitialScreen extends StatefulWidget {
  const InitialScreen({super.key});

  @override
  State<InitialScreen> createState() => _InitialScreenState();
}

class _InitialScreenState extends State<InitialScreen> {
  @override
  Widget build(BuildContext context) {
    return const Welcome(
      mainImage: "assets/images/height_men.jpg",
      title: gym_name,
      description: welcome_text,
      extraWidget: null,
      navigationWidget: GenderSelectorScreen(),
      btnText: start, isFilled: true,
    );
  }
}
