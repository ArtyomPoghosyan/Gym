import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workout/presentation/bloc/gym/exercise/current_exercise_bloc.dart';
import 'package:workout/widgets/current_item.dart';

import '../../../widgets/main_NavBar_screen.dart';

class CurrentExercise extends StatefulWidget {
  final String exerciseId;

  const CurrentExercise({super.key, required this.exerciseId});

  @override
  State<CurrentExercise> createState() => _CurrentExerciseState();
}

class _CurrentExerciseState extends State<CurrentExercise> {
  @override
  void initState() {
    Future.microtask(() {
      context
          .read<CurrentExerciseBloc>()
          .add(CurrentExerciseEventBloc(exerciseId: widget.exerciseId));
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MainNavbarScreen(
      hasAppBAr: true,
      showButtonNavBar: true,
      child: Scaffold(
          backgroundColor: Colors.white,
          body: BlocBuilder<CurrentExerciseBloc, CurrentExerciseState>(
              builder: (context, state) {
            if (state is CurrentExerciseLoadingState) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is CurrentExerciseSuccessState) {
              final resp = state.currentExerciseEntity.data;

              // return SingleChildScrollView(
              //   child: Column(
              //     children: [
              //       Center(
              //         child: SizedBox(
              //           height: 200,
              //           width: 200,
              //           child: Image.network(
              //             'https://corsproxy.io/?${resp.gifUrl}',
              //           ),
              //         ),
              //       ),
              //       Text(resp.name,
              //           style: const TextStyle(
              //               fontWeight: FontWeight.bold, fontSize: 18)),
              //       const SizedBox(
              //         height: 30,
              //       ),
              //       Padding(
              //         padding: const EdgeInsets.symmetric(horizontal: 15),
              //         child: Column(
              //           crossAxisAlignment: CrossAxisAlignment.start,
              //           children: [
              //             Padding(
              //               padding: const EdgeInsets.all(8.0),
              //               child: Column(
              //                 crossAxisAlignment: CrossAxisAlignment.start,
              //                 children: [
              //                   const Text(
              //                     "TargetMuscles: ",
              //                     style: TextStyle(
              //                         fontWeight: FontWeight.bold,
              //                         fontSize: 18),
              //                   ),
              //                   ...List.generate(resp.targetMuscles.length,
              //                       (index) {
              //                     return Column(
              //                       crossAxisAlignment:
              //                           CrossAxisAlignment.start,
              //                       children: [
              //                         Row(
              //                           children: [
              //                             Text(resp.targetMuscles[index]),
              //                           ],
              //                         ),
              //                       ],
              //                     );
              //                   })
              //                 ],
              //               ),
              //             ),
              //             Padding(
              //               padding: const EdgeInsets.all(8.0),
              //               child: Column(
              //                 crossAxisAlignment: CrossAxisAlignment.start,
              //                 children: [
              //                   const Text(
              //                     "Body part: ",
              //                     style: TextStyle(
              //                         fontWeight: FontWeight.bold,
              //                         fontSize: 18),
              //                   ),
              //                   ...List.generate(resp.bodyParts.length,
              //                       (index) {
              //                     return Row(
              //                       children: [
              //                         Text(resp.bodyParts[index]),
              //                       ],
              //                     );
              //                   }),
              //                 ],
              //               ),
              //             ),
              //             Padding(
              //               padding: const EdgeInsets.all(8.0),
              //               child: Column(
              //                 crossAxisAlignment: CrossAxisAlignment.start,
              //                 children: [
              //                   const Text(
              //                     "Equipments: ",
              //                     style: TextStyle(
              //                         fontWeight: FontWeight.bold,
              //                         fontSize: 18),
              //                   ),
              //                   ...List.generate(resp.equipments.length,
              //                       (index) {
              //                     return Text(resp.equipments[index]);
              //                   }),
              //                 ],
              //               ),
              //             ),
              //             Padding(
              //               padding: const EdgeInsets.all(8.0),
              //               child: Column(
              //                   crossAxisAlignment: CrossAxisAlignment.start,
              //                   children: [
              //                     Text("Secondary Muscles: "),
              //                     ...List.generate(resp.secondaryMuscles.length,
              //                         (index) {
              //                       return Text(resp.secondaryMuscles[index]);
              //                     }),
              //                   ]),
              //             ),
              //             Padding(
              //               padding: const EdgeInsets.all(8.0),
              //               child: Column(
              //                 crossAxisAlignment: CrossAxisAlignment.start,
              //                 children: [
              //                   const Text(
              //                     "Instructions:",
              //                     style: TextStyle(
              //                         fontWeight: FontWeight.bold,
              //                         fontSize: 18),
              //                   ),
              //                   const SizedBox(height: 10),
              //                   ...List.generate(resp.instructions.length,
              //                       (index) {
              //                     return Padding(
              //                       padding: const EdgeInsets.only(bottom: 6),
              //                       child:
              //                           Text("• ${resp.instructions[index]}"),
              //                     );
              //                   }),
              //                 ],
              //               ),
              //             ),
              //           ],
              //         ),
              //       ),
              //     ],
              //   ),
              // );
              return CurrentItem(
                item: resp,
              );
            } else if (state is CurrentExerciseFailedState) {
              print(state.err);
              return Text(state.err);
            }
            return const SizedBox.shrink();
          })),
    );
  }
}
