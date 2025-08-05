import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_unit_ruler/scale_controller.dart';
import 'package:flutter_unit_ruler/scale_line.dart';
import 'package:flutter_unit_ruler/scale_unit.dart';
import 'package:flutter_unit_ruler/unit_ruler.dart';
import 'package:workout/widgets/custom_info.dart';
import 'package:workout/widgets/wieghtKgWidget.dart';

import '../../../../services/hive_helper/hive.dart';

class WeightInKgState extends State<WeightInKg> {
  double currentWeightInKilogram = 63.0;
  late final ScaleController _unitController;
  late final ScaleUnit _scaleUnit;

  @override
  void initState() {
    _scaleUnit = UnitType.weight.kilogram;
    _unitController = ScaleController(value: currentWeightInKilogram);
    CustomInfo.handleCustomInfo("weight", currentWeightInKilogram);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final rulerBackgroundColor = Colors.black45;
    final textColor = widget.isDarkTheme ? Colors.grey : Colors.black54;
    const double rulerMarkerPositionLeft = 180;

    print(currentWeightInKilogram);
    return Stack(
      children: [
        SizedBox(
          height: 200,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 85.0),
            child: UnitRuler(
              height: 90,
              width: MediaQuery
                  .of(context)
                  .size
                  .width,
              controller: _unitController,
              scrollDirection: Axis.horizontal,
              backgroundColor: rulerBackgroundColor,
              scaleUnit: _scaleUnit,
              scaleAlignment: Alignment.topCenter,
              scalePadding: EdgeInsets.only(
                  left: MediaQuery
                      .of(context)
                      .size
                      .width * .49,
                  right: 0,
                  top: 0,
                  bottom: 40),
              scaleMarker: Container(
                  height: 130, width: 2.5, color: const Color(0xFF3EB48C)),
              scaleMarkerPositionTop: 0,
              scaleMarkerPositionLeft: MediaQuery
                  .of(context)
                  .size
                  .width * .5,
              scaleIntervalText: (index, value) => value.toInt().toString(),
              scaleIntervalTextStyle: TextStyle(color: textColor, fontSize: 14),
              scaleIntervalTextPosition: 5,
              scaleIntervalStyles: const [
                ScaleIntervalStyle(
                    color: Colors.white, width: 2, height: 30, scale: -1),
                ScaleIntervalStyle(
                    color: Colors.red, width: 2, height: 35, scale: 5),
                ScaleIntervalStyle(
                    color: Colors.yellow, width: 2, height: 45, scale: 0),
              ],
              onValueChanged: (value) =>
              {
                setState(() => currentWeightInKilogram = value.toDouble()),
                HiveHelper.gymBox.put("weight", currentWeightInKilogram),
              },
              scaleMargin: 9,
            ),
          ),
        ),
        Positioned(
          bottom: 10,
          left: MediaQuery
              .of(context)
              .size
              .width * .5,
          child: Text(
            "${currentWeightInKilogram.toInt()} ${_scaleUnit.symbol}",
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w600,
              color: widget.isDarkTheme ? Colors.white : Colors.black54,
            ),
          ),
        ),
      ],
    );
  }
}