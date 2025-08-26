import 'dart:async';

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
  late ScrollController _scrollController;
  Timer? _debounce;
  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
    context
        .read<CurrentBodyBloc>()
        .add(CurrentBodyEventBloc(name: widget.name));
  }

  void _onScroll() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 10), () {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        final state = context.read<CurrentBodyBloc>().state;
        if (state is CurrentBodySuccessState &&
            state.currentBodyData.metadata.nextPage != null) {
          final nextPage = state.currentBodyData.metadata.nextPage!;

          context
              .read<CurrentBodyBloc>()
              .add(LoadMoreCurrentBodyEvent(nextPageUrl: nextPage));
        }
      }
    });
  }

  // void _onScroll()  {
  //
  //   if (_scrollController.position.pixels >=
  //       _scrollController.position.maxScrollExtent - 200) {
  //     final state = context.read<CurrentBodyBloc>().state;
  //     if (state is CurrentBodySuccessState &&
  //         state.currentBodyData.metadata.nextPage != null) {
  //       // if (_isLoading) {
  //         final nextPage = state.currentBodyData.metadata.nextPage!;
  //         context.read<CurrentBodyBloc>().add(
  //               LoadMoreCurrentBodyEvent(nextPageUrl: nextPage),
  //             );
  //
  //     }
  //   }
  // }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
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
            return ListView.builder(
                controller: _scrollController,
                itemCount: resp.length,
                itemBuilder: (context, index) {
                  final response = resp[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BlocProvider(
                            create: (_) => CurrentExerciseBloc(ExerciseImpl()),
                            child: CurrentExercise(
                                exerciseId: response.exerciseId),
                          ),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: BoxDecoration(
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.grey,
                                offset: Offset.zero,
                                blurRadius: 10,
                                spreadRadius: 2.0,
                              ),
                              BoxShadow(
                                color: Colors.white,
                                offset: Offset.zero,
                                blurRadius: 0.0,
                                spreadRadius: 0.0,
                              ),
                            ],
                            border: Border.all(color: Colors.grey, width: 1),
                            borderRadius: BorderRadius.circular(8)),
                        child: Row(
                          children: [
                            SizedBox(
                                height: 120,
                                child: Image.network(
                                  fit: BoxFit.cover,
                                  'https://corsproxy.io/?${response.gifUrl}',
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
                                  response.name,
                                  style: const TextStyle(fontSize: 12),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text("Targetasd: ",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 18)),
                                    ...response.targetMuscles.map(
                                      (item) => Text(item),
                                    ),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text("Equipment",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 18)),
                                    ...response.equipments
                                        .map((item) => Text(item))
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
