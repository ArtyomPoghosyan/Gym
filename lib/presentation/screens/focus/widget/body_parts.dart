import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:workout/configs/arr/arr.dart';

import '../../../../services/hive_helper/hive.dart';

class BodyParts extends StatefulWidget {
 final ValueChanged<bool> onFilledChanged;
   BodyParts({super.key, required this.onFilledChanged,});

  @override
  State<BodyParts> createState() => _BodyPartsState();
}

class _BodyPartsState extends State<BodyParts> {
  bool isChecked = false;
  List selectedCards = [];
  bool isSelectedAll = false;


  void handleAllSelected() {
    setState(() {

      if (isSelectedAll) {
        isSelectedAll = false;
        selectedCards = [];
      } else {
        isSelectedAll = true;
        bodyParts.forEach((item) {
          selectedCards.add(item['title']);
        });
      }
      HiveHelper.gymBox.put("focus", selectedCards);
      widget.onFilledChanged(selectedCards.isNotEmpty);

    });
  }

  @override
  Widget build(BuildContext context) {
    // print(selectedCards);
    final List<String> bodyTitles =
        bodyParts.map((e) => e['title'] as String).toList();
    final List<String> bodyImages =
        bodyParts.map((e) => e['image'] as String).toList();
    return SizedBox(
      height: 400,
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Column(
              children: [
                // Expanded(
                //   flex: 20,
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.6,
                  height: 380,
                  child: Image.asset(
                    "assets/images/height_men.jpg",
                    fit: BoxFit.cover,
                  ),
                ),
                // ),
                Expanded(
                  flex: 1,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Checkbox(
                          value: isChecked,
                          onChanged: (bool? value) {
                            setState(() {
                              isChecked = value!;
                            });
                            handleAllSelected();
                          }),
                     const SizedBox(
                        width: 15,
                      ),
                      GestureDetector(
                        onTap: handleAllSelected,
                        child:  Text(
                          "Select All",
                          style: TextStyle(color:isSelectedAll? Colors.green:Colors.white, fontSize: 18),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Column(
              children: [
                // SelectSingleCard(context, title: 'sdf', onTap: (){},)

                Expanded(
                  child: ListView.builder(
                      itemCount: bodyParts.length,
                      itemBuilder: (context, index) {
                        final body = bodyParts[index];

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              widget.onFilledChanged(selectedCards.isNotEmpty);
                              if (selectedCards.contains(body['title'])) {
                                selectedCards.remove(body['title']);
                              } else {
                                selectedCards.add(body['title']);
                              };
                              HiveHelper.gymBox.put("focus", selectedCards);
                            });
                          },
                          child: Row(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: selectedCards
                                                .contains(body['title'])
                                            ? Colors.green
                                            : Colors.transparent,
                                        width: 2)),
                                height: 50,
                                width: 50,
                                child: Image.asset(body['image']),
                              ),
                              const SizedBox(
                                width: 12,
                              ),
                              Text(
                                body['title'],
                                style: TextStyle(
                                    fontSize: 14,
                                    color: selectedCards.contains(body['title'])
                                        ? Colors.green
                                        : Colors.white),
                              ),
                            ],
                          ),
                        );
                      }),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
