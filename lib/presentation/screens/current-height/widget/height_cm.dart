import 'package:flutter/material.dart';
import 'package:flutter_unit_ruler/scale_controller.dart';
import 'package:flutter_unit_ruler/scale_line.dart';
import 'package:flutter_unit_ruler/scale_unit.dart';
import 'package:flutter_unit_ruler/unit_ruler.dart';
import 'package:workout/presentation/screens/current-height/height_screen.dart';
import 'package:workout/widgets/custom_info.dart';
import 'package:workout/widgets/heightCmWidget.dart';

import '../../../../services/hive_helper/hive.dart';

class HeightInCmState extends State<HeightInCm> {
  final darkThemeColor = Colors.black45;
  final lightThemeColor = Colors.black45;
  double currentHeightInCentimeter = 152.0;
  late ScaleController _unitController;
  late final ScaleUnit _scaleUnit;

  @override
  void initState() {
    _scaleUnit = UnitType.length.centimeter;
    CustomInfo.handleCustomInfo("height", currentHeightInCentimeter);
    _unitController = ScaleController(value: currentHeightInCentimeter);
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    print(currentHeightInCentimeter);
    final themeColor =
    widget.isDarkTheme ? Colors.black45 : Colors.black45;
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: UnitRuler(
              height: 253,
              width: MediaQuery
                  .of(context)
                  .size
                  .width,
              scaleUnit: _scaleUnit,
              controller: _unitController,
              scrollDirection: Axis.vertical,
              backgroundColor: Colors.transparent,
              scaleAlignment: Alignment.topLeft,
              scalePadding: const EdgeInsets.only(left: 0, right: 10, top: 110),
              scaleMargin: 260,
              scaleMarker: Container(
                  height: 2, width: 240, color: const Color(0xFF3EB48C)),
              scaleMarkerPositionTop: 110,
              scaleMarkerPositionLeft: 0,
              scaleIntervalText: (index, value) => value.toInt().toString(),
              scaleIntervalTextStyle: TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
              scaleIntervalTextPosition: 0,
              scaleIntervalStyles: const [
                ScaleIntervalStyle(
                    color: const Color(0xFFBCC2CB),
                    width: 35,
                    height: 2,
                    scale: -1),
                ScaleIntervalStyle(
                    color: Colors.limeAccent, width: 50, height: 2.5, scale: 0),
                ScaleIntervalStyle(
                    color: const Color(0xFFBCC2CB),
                    width: 40,
                    height: 2,
                    scale: 5),
              ],
              onValueChanged: (value) =>
              {
              setState(
              () => currentHeightInCentimeter = value.toDouble()),
              HiveHelper.gymBox.put("height", currentHeightInCentimeter),
          }),
        ),
        Positioned(
          bottom: 310,
          left: 190,
          child: Text(
            "${currentHeightInCentimeter.toInt()} ${_scaleUnit.symbol}",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w600,
              color: widget.isDarkTheme ? Colors.white : Colors.black54,
            ),
          ),
          // CustomBtn(handleBtn: (){}, btnText: 'Con')

        ),
        // Positioned(
        //     bottom: 0,
        //     left: 90,
        //     top: 5,
        //     child: Image.asset(
        //       'assets/images/vector_men.png',
        //       height: 300,
        //     )),
      ],
    );
  }
}