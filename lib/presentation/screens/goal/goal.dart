import 'package:flutter/material.dart';
import 'package:workout/configs/arr/arr.dart';
import 'package:workout/configs/strings/strings.dart';
import 'package:workout/presentation/screens/focus/focus.dart';
import 'package:workout/widgets/stepsWidget.dart';

import '../../../data/models/cardModel.dart';
import '../../../data/models/cardModel.dart';
import '../../../services/hive_helper/hive.dart';

class Goal extends StatefulWidget {
  const Goal({super.key});

  @override
  State<Goal> createState() => _GoalState();
}

int isSelected = -1;
late CardModel currentCard;

class _GoalState extends State<Goal> {
  void handleCard(int id) {
    setState(() {
      isSelected = id;
      currentCard = CardModel.fromMap(cardsArr[isSelected]);
      HiveHelper.gymBox.put("goal",currentCard.title);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Welcome(
        mainImage: "assets/images/height_men.jpg",
        image: "assets/images/gender.png",
        title: "What is your main goal",
        extraWidget: SizedBox(
          height: 400,
          child: ListView.builder(
              itemCount: cardsArr.length,
              itemBuilder: (context, index) {
                final cards = cardsArr[index];
                final selectedId = cards['id'] == isSelected;
                return GestureDetector(
                  onTap: () => handleCard(cards['id']),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Card(
                          color: selectedId ? Colors.green : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide(
                                width: 3,
                                color: selectedId
                                    ? Colors.green
                                    : Colors.transparent),
                          ),
                          child: Container(
                            width: MediaQuery.of(context).size.width,
                            height: 70,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(cards['title'].toString()),
                                Text(cards['description'].toString()),
                              ],
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                );
              }),
        ),
        navigationWidget: FocusScreen(), btnText: continueStr,);
  }
}
