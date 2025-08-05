import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workout/presentation/screens/current_exercise/current_exercise.dart';

import '../../../data/repository/exercise_impl/exercise_impl.dart';
import '../../../widgets/main_NavBar_screen.dart';
import '../../bloc/gym/current_body/current_body_bloc.dart';
import '../../bloc/gym/exercise/current_exercise_bloc.dart';

class CurrentBodyPart extends StatefulWidget {
  final String name;

  const CurrentBodyPart({super.key, required this.name});

  @override
  State<CurrentBodyPart> createState() => _CurrentBodyPartState();
}

class _CurrentBodyPartState extends State<CurrentBodyPart> {
  @override
  void initState() {
    context
        .read<CurrentBodyBloc>()
        .add(CurrentBodyEventBloc(name: widget.name));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MainNavbarScreen(
      hasAppBAr: true,
      showButtonNavBar: true,
      child: Scaffold(
        backgroundColor: Colors.white,

        body: BlocBuilder<CurrentBodyBloc, CurrentBodyState>(
            builder: (context, state) {
          if (state is CurrentBodySuccessState) {
            final resp = state.currentBodyData.data;
            print(resp);
            return ListView.builder(
                itemCount: resp.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BlocProvider(
                            create: (_) => CurrentExerciseBloc(ExerciseImpl()),
                            child: CurrentExercise(
                                exerciseId: resp[index].exerciseId),
                          ),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey, width: 1),
                            borderRadius: BorderRadius.circular(8)),
                        child: Row(
                          children: [
                            SizedBox(
                                height: 120,
                                child: Image.network(
                                  fit: BoxFit.cover,
                                  'https://corsproxy.io/?${resp[index].gifUrl}',
                                )),
                            const SizedBox(
                              width: 10,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text("Exercise name: ",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18)),
                                Text(
                                  resp[index].name,
                                  style: const TextStyle(fontSize: 12),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text("Target: ",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 18)),
                                    ...List.generate(
                                        resp[index].targetMuscles.length, (i) {
                                      return Text(resp[index].targetMuscles[i]);
                                    }),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text("Equipment",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 18)),
                                    ...List.generate(
                                        resp[index].equipments.length, (i) {
                                      return Text(resp[index].equipments[i]);
                                    })
                                  ],
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                });
          }
          return const SizedBox.shrink();
        }),
      ),
    );
  }
}
