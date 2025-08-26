import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:workout/configs/strings/strings.dart';
import 'package:workout/presentation/screens/current-height/height_screen.dart';
import 'package:workout/presentation/screens/gender-selection/widget/selector.dart';
import 'package:workout/widgets/stepsWidget.dart';

import '../../../services/hive_helper/hive.dart';

class GenderSelectorScreen extends StatefulWidget {
  const GenderSelectorScreen({super.key});

  @override
  State<GenderSelectorScreen> createState() => _GenderSelectorState();
}

class _GenderSelectorState extends State<GenderSelectorScreen> {
  late bool isFilled= false;
  final List<Map<String, dynamic>> listOfSelectingImages = [
    {"title": "men", "images": "assets/images/men.webp", "hasBorder": false},
    {"title": "girl", "images": "assets/images/girl.jpg", "hasBorder": false},
  ];

  void handleOnSelectedGender(String title) {
    HiveHelper.gymBox.put("geneder", title);
    print(HiveHelper.gymBox.values);
    if(title.isNotEmpty){
      isFilled= true;
    }
    else {
      isFilled= false;
    }
  }

  void toggleImages(index) {
    setState(() {
      if (listOfSelectingImages[index]["hasBorder"]) return;
      for (int i = 0; i < listOfSelectingImages.length; i++) {
        if (i == index) {
          listOfSelectingImages[i]['hasBorder'] = true;
        } else {
          listOfSelectingImages[i]["hasBorder"] = false;
        }
      }
    });
    // print(selectedGender);
  }

  @override
  Widget build(BuildContext context) {
    return Welcome(
      mainImage: "assets/images/height_men.jpg",
      image: "assets/images/gender.png",
      title: "What is your gender",
      extraWidget: Selector(
          listOfSelectingImages: listOfSelectingImages,
          toggleImages: toggleImages,
          onSelectedGender: handleOnSelectedGender),
      navigationWidget: HeightScreen(), btnText: continueStr, isFilled: isFilled,
    );
  }
}
