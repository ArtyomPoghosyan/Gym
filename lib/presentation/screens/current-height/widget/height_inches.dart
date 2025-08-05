import 'package:flutter/material.dart';
import 'package:flutter_unit_ruler/flutter_unit_ruler.dart';
import 'package:flutter_unit_ruler/scale_controller.dart';
import 'package:flutter_unit_ruler/scale_unit.dart';
import 'package:workout/presentation/screens/current-height/height_screen.dart';
import 'package:workout/widgets/custom_info.dart';
import 'package:workout/widgets/heightInchWidget.dart';

import '../../../../services/hive_helper/hive.dart';

class HeightInInchesState extends State<HeightInInches> {
  final darkThemeColor =  Colors.black45;
  final lightThemeColor =  Colors.black45;
  double currentHeightInInches = 68.0;
  late final ScaleController _unitController;
  late final ScaleUnit _scaleUnit;

  @override
  void initState() {
    print("_HeightInInchesState");
    CustomInfo.handleCustomInfo("height", currentHeightInInches);
    _scaleUnit = UnitType.length.inch;
    _unitController = ScaleController(value: currentHeightInInches);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    print(currentHeightInInches);
    final rulerBackgroundColor =
    widget.isDarkTheme ? darkThemeColor : lightThemeColor;
    final textColor = Colors.white;
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return SizedBox(
      height: MediaQuery.of(context).size.height*1,
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: UnitRuler(
              height: screenHeight * 0.55,  // Adjust based on available height
              width: 400,  // Adjust based on available width
              scaleUnit: _scaleUnit,
              controller: _unitController,
              scrollDirection: Axis.vertical,
              backgroundColor:  Colors.transparent,
              scalePadding: EdgeInsets.only(
                left: 70,
                right: 0,
                top: screenWidth * 0.38,
              ),
              scaleAlignment: Alignment.topRight,
              scaleMargin: 0,
              scaleMarker: Container(
                height: 2,
                width: 200,  // Adjust marker width for responsiveness
                color: const Color(0xFF3EB48C),
              ),
              scaleMarkerPositionTop: screenHeight *.18,
              scaleMarkerPositionLeft: 90,
              scaleIntervalText: (index, value) {
                final feet = value ~/ 12;
                final inches = (value % 12).toInt();
                return inches == 0 ? "$feet.0" : "$feet.$inches";
              },
              scaleIntervalTextStyle: TextStyle(
                color: textColor,
                fontSize: 14, // Responsive text size
              ),
              scaleIntervalTextPosition: 80,
              scaleIntervalStyles: const [
                ScaleIntervalStyle(
                    color: Colors.white70, width: 35, height: 2, scale: -1),
                ScaleIntervalStyle(
                    color: Colors.yellow, width: 55, height: 2.5, scale: 0),
                ScaleIntervalStyle(
                    color: Colors.redAccent, width: 40, height: 2, scale: 6),
              ],
              onValueChanged: (value) =>
              {
                      setState(() => currentHeightInInches = value.toDouble()),
                HiveHelper.gymBox.put("height", currentHeightInInches),
                    }),
          ),
          Positioned(
            left: 100,
            top: screenHeight * 0.14,
            child: Text(
              "${_formatFeetAndInches(currentHeightInInches)} Ft",
              style: TextStyle(
                fontSize: 24,  // Responsive text size
                fontWeight: FontWeight.w600,
                color: Colors.white ,
              ),
            ),
          ),
        ],
      ),
    );

  }

  String _formatFeetAndInches(double inches) {
    final feet = inches ~/ 12;
    final remainingInches = (inches % 12).toInt();
    return remainingInches == 0 ? "$feet" : "$feet.$remainingInches";
  }
}
