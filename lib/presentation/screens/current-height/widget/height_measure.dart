import 'package:flutter/material.dart';
import 'package:workout/presentation/screens/age/age-screen.dart';

import '../../../../widgets/custom_btn.dart';
import '../../../../widgets/heightCmWidget.dart';
import '../../../../widgets/heightInchWidget.dart';

class HeightMeasure extends StatefulWidget {
  final String heightUnit;
  final  tabController;
  final bool isDarkTheme;
  final void Function(String?) setRange;

  const HeightMeasure(
      {super.key,
      required this.heightUnit,
      required this.tabController,
      required this.isDarkTheme,
      required this.setRange});

  @override
  State<HeightMeasure> createState() => _HeightMeasureState();
}

class _HeightMeasureState extends State<HeightMeasure> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: TabBarView(controller: widget.tabController, children: [
        SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: ['Ft', 'Cm'].map((unit) {
                  return Row(
                    children: [
                      Transform.scale(
                        scale: 1.1,
                        child: Radio<String>(
                          value: unit,
                          activeColor: Colors.white,
                          groupValue: widget.heightUnit,
                          onChanged: widget.setRange,
                        ),
                      ),
                      Text(
                        unit,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 50),
                    ],
                  );
                }).toList(),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: widget.heightUnit == "Ft"
                    ? HeightInInches(isDarkTheme: widget.isDarkTheme)
                    : HeightInCm(isDarkTheme: widget.isDarkTheme),
              ),

            ],
          ),
        ),
      ]),
    );
  }
}
