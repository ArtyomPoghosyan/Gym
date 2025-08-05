
import 'package:flutter/material.dart';
import 'package:geekyants_flutter_gauges/geekyants_flutter_gauges.dart';


///
/// The following code  is a Simple Example of [LinearGauge] Widget.
/// You can customize the [LinearGauge] Widget as per your need.
///
class LinearGaugeExample extends StatefulWidget {
  const LinearGaugeExample({Key? key}) : super(key: key);
  @override
  State<LinearGaugeExample> createState() => _LinearGaugeExampleState();
}

class _LinearGaugeExampleState extends State<LinearGaugeExample> {
  @override
  Widget build(BuildContext context) {
    return  LinearGauge(
          gaugeOrientation: GaugeOrientation.horizontal,
          enableGaugeAnimation: true,
          rulers: RulerStyle(
            rulerPosition: RulerPosition.bottom,
          ),
          linearGaugeBoxDecoration:const LinearGaugeBoxDecoration(
            thickness: 15,
            linearGradient: LinearGradient(
              colors: [
                Colors.blue,
                Colors.green,
                Colors.yellow,
                Colors.red,
                Colors.grey,
              ],
              stops: [0.0, 0.25,0.25,0.25, 1.0],
            ),
          ),
          pointers: const [
            Pointer(
              value: 45,
              shape: PointerShape.circle,
              color:Colors.black ,
              height: 12,
            ),
          ],
        );

  }
}

///
/// The following code  is a Simple Example of [RadialGauge] Widget.
/// You can customize the [RadialGauge] Widget as per your need.
///

// class RadialGaugeExample extends StatefulWidget {
//   const RadialGaugeExample({super.key});
//
//   @override
//   State<RadialGaugeExample> createState() => _RadialGaugeExampleState();
// }
//
// class _RadialGaugeExampleState extends State<RadialGaugeExample> {
//   @override
//   Widget build(BuildContext context) {
//     return const Scaffold(
//       backgroundColor: Colors.white,
//       body: RadialGauge(
//         track: RadialTrack(
//           start: 0,
//           end: 100,
//         ),
//         needlePointer: [
//           NeedlePointer(
//             value: 30,
//           ),
//         ],
//       ),
//     );
//   }
// }