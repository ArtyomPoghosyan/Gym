import 'package:flutter/material.dart';
import 'package:workout/configs/strings/strings.dart';
import 'package:workout/presentation/screens/age/age-screen.dart';
import 'package:workout/presentation/screens/current-wieght/widget/wieghtMeasure.dart';

import '../../../widgets/stepsWidget.dart';

class WeightScreen extends StatefulWidget {
  const WeightScreen({super.key});

  @override
  State<WeightScreen> createState() => _WeightScreenState();
}

class _WeightScreenState extends State<WeightScreen>
    with SingleTickerProviderStateMixin {
  final darkThemeColor = Colors.black45;
  final lightThemeColor = Colors.blueGrey;
  String weightUnit = 'Kg';
  bool isDarkTheme = true;
  late TabController tabController;

  void setWeightUnit(String? value) => setState(() => weightUnit = value!);

  @override
  void initState() {
    tabController = TabController(length: 1, vsync: this);
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    tabController.dispose(); // Dispose of the controller when done
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Welcome(
        mainImage: "assets/images/height_men.jpg",
        title: "Weight in",
        extraWidget: WieghtMeasure(
            tabController: tabController,
            isDarkTheme: isDarkTheme,
            weightUnit: weightUnit,
            darkThemeColor: darkThemeColor,
            lightThemeColor: lightThemeColor,
            setWeightUnit: setWeightUnit),
        navigationWidget: AgeScreen(), btnText: continueStr, isFilled: true,);
  }
}
