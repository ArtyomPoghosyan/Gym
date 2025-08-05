// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// class CurrentCard extends StatefulWidget {
//   const CurrentCard({super.key});
//
//   @override
//   State<CurrentCard> createState() => _CurrentCardState();
// }
//
// class _CurrentCardState extends State<CurrentCard> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//
//       body: BlocBuilder<CurrentBodyBloc, CurrentBodyState>(
//           builder: (context, state) {
//             if (state is CurrentBodySuccessState) {
//               final resp = state.currentBodyData.data;
//               print(resp);
//               return ListView.builder(
//                   itemCount: resp.length,
//                   itemBuilder: (context, index) {
//                     return GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => BlocProvider(
//                               create: (_) => CurrentExerciseBloc(ExerciseImpl()),
//                               child: CurrentExercise(
//                                   exerciseId: resp[index].exerciseId),
//                             ),
//                           ),
//                         );
//                       },
//                       child: Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Container(
//                           decoration: BoxDecoration(
//                               border: Border.all(color: Colors.grey, width: 1),
//                               borderRadius: BorderRadius.circular(8)),
//                           child: Row(
//                             children: [
//                               SizedBox(
//                                   height: 120,
//                                   child: Image.network(
//                                     fit: BoxFit.cover,
//                                     'https://corsproxy.io/?${resp[index].gifUrl}',
//                                   )),
//                               const SizedBox(
//                                 width: 10,
//                               ),
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   const Text("Exercise name: ",
//                                       style: TextStyle(
//                                           fontWeight: FontWeight.bold,
//                                           fontSize: 18)),
//                                   Text(
//                                     resp[index].name,
//                                     style: const TextStyle(fontSize: 12),
//                                   ),
//                                   Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       const Text("Target: ",
//                                           style: TextStyle(
//                                               fontWeight: FontWeight.bold,
//                                               fontSize: 18)),
//                                       ...List.generate(
//                                           resp[index].targetMuscles.length, (i) {
//                                         return Text(resp[index].targetMuscles[i]);
//                                       }),
//                                     ],
//                                   ),
//                                   Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       const Text("Equipment",
//                                           style: TextStyle(
//                                               fontWeight: FontWeight.bold,
//                                               fontSize: 18)),
//                                       ...List.generate(
//                                           resp[index].equipments.length, (i) {
//                                         return Text(resp[index].equipments[i]);
//                                       })
//                                     ],
//                                   )
//                                 ],
//                               )
//                             ],
//                           ),
//                         ),
//                       ),
//                     );
//                   });
//             }
//             return const SizedBox.shrink();
//           }),
//     ),;
//   }
// }
