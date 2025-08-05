import 'package:flutter/material.dart';
import 'package:numberpicker/numberpicker.dart';
import 'package:workout/presentation/screens/goal/goal.dart';
import 'package:workout/widgets/custom_info.dart';

import '../../../../services/hive_helper/hive.dart';

class CurrentAge extends StatefulWidget {
  final int currentAge;
  final ValueChanged<int> onAgeChanged;

  const CurrentAge({
    super.key,
    required this.currentAge,
    required this.onAgeChanged,
    // required this.onAgeChanged,
  });

  @override
  State<CurrentAge> createState() => _CurrentAgeState();


}



class _CurrentAgeState extends State<CurrentAge> {

  @override
  void initState() {
    // final hasAge = HiveHelper.gymBox.containsKey("age");
    // if(!hasAge){
    //   HiveHelper.gymBox.put("age", widget.currentAge);
    // }
    CustomInfo.handleCustomInfo("age", widget.currentAge);
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          children: [
            const Positioned(
                top: 50,
                left: 0,
                right: 0,
                child: Divider(
                  thickness: 2,
                )),
            NumberPicker(
              textStyle: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  decoration: TextDecoration.none),
              value: widget.currentAge,
              minValue: 1,
              maxValue: 90,
              onChanged: (value) => setState(() {
                widget.onAgeChanged(value);
                print('age: $value');
                print('currentage: ${widget.currentAge}');
                HiveHelper.gymBox.put("age", value);
              }),
            ),
            const Positioned(
                bottom: 50,
                left: 0,
                right: 0,
                child: Divider(
                  thickness: 2,
                )),
          ],
        ),
      ],
    );
  }
}
