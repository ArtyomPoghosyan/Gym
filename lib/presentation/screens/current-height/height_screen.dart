import 'package:flutter/material.dart';
import 'package:workout/configs/strings/strings.dart';
import 'package:workout/presentation/screens/current-height/widget/height_measure.dart';
import 'package:workout/presentation/screens/current-wieght/weight_screen.dart';
import 'package:workout/widgets/stepsWidget.dart';

class HeightScreen extends StatefulWidget {
  const HeightScreen({super.key});

  @override
  State<HeightScreen> createState() => _HeightScreenState();
}

class _HeightScreenState extends State<HeightScreen>
    with SingleTickerProviderStateMixin {
  final darkThemeColor = Colors.black45;
  final lightThemeColor = Colors.blueGrey;
  String heightUnit = 'Ft';
  String weightUnit = 'Kg';
  bool isDarkTheme = true;
  late TabController tabController;

  void setRange(String? value) => setState(() => heightUnit = value!);

  @override
  void initState() {
    tabController = TabController(length: 1, vsync: this);
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    tabController.dispose(); // Dispose of the controller when done
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Welcome(
        mainImage: "assets/images/height_men.jpg",
        title: "Height in",
        extraWidget: HeightMeasure(
            heightUnit: heightUnit,
            tabController: tabController,
            isDarkTheme: isDarkTheme,
            setRange: setRange),

        navigationWidget: const WeightScreen(), btnText: continueStr, isFilled: true,);
    // return Scaffold(
    //     backgroundColor: isDarkTheme ? darkThemeColor : lightThemeColor,
    //     body: DefaultTabController(
    //       length: 2,
    //       child: TabBarView(controller: tabController, children: [
    //         SingleChildScrollView(
    //           child: Column(
    //             mainAxisAlignment: MainAxisAlignment.center,
    //             children: [
    //               // Image.asset(
    //               //   "assets/images/vector_men.png",
    //               //   width: 235,
    //               //   fit: BoxFit.fill,
    //               // ),
    //               // Text(
    //               //   "Height in",
    //               //   style: TextStyle(
    //               //     fontSize: 22,
    //               //     fontWeight: FontWeight.bold,
    //               //     color:  Colors.white,
    //               //   ),
    //               // ),
    //               // const SizedBox(height: 8),
    //               Row(
    //                 mainAxisAlignment: MainAxisAlignment.center,
    //                 children: ['Ft', 'Cm'].map((unit) {
    //                   return Row(
    //                     children: [
    //                       Transform.scale(
    //                         scale: 1.1,
    //                         child: Radio<String>(
    //                           value: unit,
    //                           activeColor: Colors.white,
    //                           groupValue: heightUnit,
    //                           onChanged: setRange,
    //                         ),
    //                       ),
    //                       Text(
    //                         unit,
    //                         style: TextStyle(
    //                           fontSize: 18,
    //                           fontWeight: FontWeight.bold,
    //                           color:
    //                                Colors.white ,
    //                         ),
    //                       ),
    //                       const SizedBox(width: 50),
    //                     ],
    //                   );
    //                 }).toList(),
    //               ),
    //               const SizedBox(height: 8),
    //               Padding(
    //                 padding: const EdgeInsets.all(8.0),
    //                 child: heightUnit == "Ft"
    //                     ? HeightInInches(isDarkTheme: isDarkTheme)
    //                     : HeightInCm(isDarkTheme: isDarkTheme),
    //               ),
    //               SizedBox(height: 20,),
    //               CustomBtn(
    //                   btnText: "Continue",
    //                   handleBtn: () => Navigator.pushReplacement(
    //                       context,
    //                       MaterialPageRoute(
    //                           builder: (context) =>
    //                                AgeScreen())))
    //             ],
    //           ),
    //         ),
    //       ]),
    //     ));
  }
}
