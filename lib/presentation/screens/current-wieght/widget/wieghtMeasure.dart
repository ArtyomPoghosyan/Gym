import 'package:flutter/material.dart';

import '../../../../widgets/wieghtInchWidget.dart';
import '../../../../widgets/wieghtKgWidget.dart';
import 'linearGuage.dart';

class WieghtMeasure extends StatefulWidget {
  final TabController tabController;
  final bool isDarkTheme;
  final String weightUnit;
  final Color darkThemeColor;
  final Color lightThemeColor;
  Function(String? value) setWeightUnit;

  WieghtMeasure(
      {super.key,
      required this.tabController,
      required this.isDarkTheme,
      required this.weightUnit,
      required this.darkThemeColor,
      required this.lightThemeColor,
      required this.setWeightUnit});

  @override
  State<WieghtMeasure> createState() => _WieghtMeasureState();
}

class _WieghtMeasureState extends State<WieghtMeasure> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          widget.isDarkTheme ? widget.darkThemeColor : widget.lightThemeColor,
      body: DefaultTabController(
        length: 1,
        child: TabBarView(
          controller: widget.tabController,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Column(
                children: [
                  // Container(
                  //     width: 300,
                  //     height: 300,
                  //     child: Image.asset(
                  //       "assets/images/vector_wieght.png",
                  //       fit: BoxFit.fill,
                  //     )),

                  // const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: ['Kg', 'Lbs'].map((unit) {
                        return Row(
                          children: [
                            Transform.scale(
                              scale: 1.1,
                              child: Radio<String>(
                                value: unit,
                                activeColor: Colors.white70,
                                groupValue: widget.weightUnit,
                                onChanged: widget.setWeightUnit,
                              ),
                            ),
                            Text(
                              unit,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: widget.isDarkTheme
                                    ? Colors.white
                                    : Colors.black54,
                              ),
                            ),
                            // const SizedBox(width: 50),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                  // const SizedBox(height: 50),
                  Text("Your Body Mass Index(BMI) is"),
                  Text("25"),
                  // SizedBox(
                  //   height: 10,
                  // ),
                  LinearGaugeExample(),
                  SizedBox(
                    height: 10,
                  ),
                  Text("Your BMI shows that you are Overweight!"),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: widget.weightUnit == "Kg"
                        ? WeightInKg(isDarkTheme: widget.isDarkTheme)
                        : WeightInLbs(isDarkTheme: widget.isDarkTheme),
                  ),
                  Expanded(child: Container()),
                  SizedBox(
                    height: 35,
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
