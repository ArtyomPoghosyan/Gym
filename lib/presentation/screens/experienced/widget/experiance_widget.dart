// import 'package:flutter/material.dart';
// import 'package:workout/configs/arr/arr.dart';
//
// class ExperianceWidget extends StatefulWidget {
//   const ExperianceWidget({super.key});
//
//   @override
//   State<ExperianceWidget> createState() => _ExperianceWidgetState();
// }
//
// class _ExperianceWidgetState extends State<ExperianceWidget> {
//   int itemIndex = -1;
//
//   void handleExperience(int num) {
//     setState(() {
//       itemIndex = num;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         SizedBox(
//           height: 400,
//           child: ListView.builder(
//               itemCount: experiencedList.length,
//               itemBuilder: (context, index) {
//                 final experienced = experiencedList[index];
//                 final selectedItem = index == itemIndex;
//                 return Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: GestureDetector(
//                     onTap: () => handleExperience(index),
//                     child: ListTile(
//                       shape: RoundedRectangleBorder(
//                           side: BorderSide(
//                             color: selectedItem ? Colors.green : Colors.white,
//                             width: 2,
//                           ),
//                           borderRadius: BorderRadius.circular(12)),
//                       title: Text(experienced['title']),
//                       subtitle: Text(experienced['description']),
//                       trailing: Image.asset(
//                         experienced['image'],
//                         color: Colors.red,
//                       ),
//                     ),
//                   ),
//                 );
//               }),
//         )
//       ],
//     );
//   }
// }
