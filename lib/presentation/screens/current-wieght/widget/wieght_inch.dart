import 'package:flutter/material.dart';
import 'package:flutter_unit_ruler/scale_controller.dart';
import 'package:flutter_unit_ruler/scale_interval.dart';
import 'package:flutter_unit_ruler/scale_line.dart';
import 'package:flutter_unit_ruler/scale_unit.dart';
import 'package:flutter_unit_ruler/unit_ruler.dart';
import 'package:workout/widgets/wieghtInchWidget.dart';

import '../../../../services/hive_helper/hive.dart';
import '../../../../widgets/custom_info.dart';

class WeightInLbsState extends State<WeightInLbs> {
  double currentWeightInPound = 56.0;
  late final ScaleController _unitController;

  @override
  void initState() {
    _unitController = ScaleController(value: currentWeightInPound);
    CustomInfo.handleCustomInfo("weight", currentWeightInPound);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    print(currentWeightInPound);
    final rulerBackgroundColor = Colors.black45;
    final textColor = widget.isDarkTheme ? Colors.grey : Colors.black54;
    const double rulerMarkerPositionLeft = 180;
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.only(
            top: 40,
          ),
          child: UnitRuler(
              height: 200,
              width: MediaQuery.of(context).size.width,
              controller: _unitController,
              backgroundColor: rulerBackgroundColor,
              scrollDirection: Axis.horizontal,
              // scaleUnit: UnitType.weight.pound, or
              scaleUnit: ScaleUnit(
                name: 'pound',
                symbol: 'lb',
                subDivisionCount: 10,
                scaleIntervals: List.generate(
                    15,
                    (i) => ScaleIntervals(
                        begin: i * 10, end: (i + 1) * 10, scale: 1)),
              ),
              scaleMargin: 9,
              scalePadding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.width * .49,
                  right: 0,
                  top: 0,
                  bottom: 0),
              scaleMarker: Container(
                  height: 210, width: 2, color: const Color(0xFF46E252)),
              scaleMarkerPositionTop: 10,
              scaleMarkerPositionLeft: MediaQuery.of(context).size.width * .5,
              scaleAlignment: Alignment.bottomCenter,
              scaleIntervalText: (index, value) => value.toInt().toString(),
              scaleIntervalTextStyle: TextStyle(color: textColor, fontSize: 14),
              scaleIntervalTextPosition: 50,
              scaleIntervalStyles: const [
                ScaleIntervalStyle(
                    color: Colors.yellow, width: 2, height: 35, scale: -1),
                ScaleIntervalStyle(
                    color: Colors.yellow, width: 2, height: 35, scale: 5),
                ScaleIntervalStyle(
                    color: Colors.red, width: 2, height: 45, scale: 0)
              ],
              onValueChanged: (value) => {
                    setState(() => currentWeightInPound = value.toDouble()),
                    HiveHelper.gymBox.put("weight", currentWeightInPound),
                  }),
        ),
        Positioned(
          bottom: 90,
          left: MediaQuery.of(context).size.width * .5,
          child: Text(
            "${currentWeightInPound.toInt()} lbs",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: widget.isDarkTheme ? Colors.white : Colors.black54,
            ),
          ),
        ),
      ],
    );
  }
}
