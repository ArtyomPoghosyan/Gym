import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workout/domain/entities/trainings/training_response/training_response.dart';
import 'package:workout/presentation/bloc/gym/training_bloc.dart';

class Training extends StatefulWidget {
  const Training({super.key});

  @override
  State<Training> createState() => _TrainingState();
}

class _TrainingState extends State<Training> {
  @override
  void initState() {
    context.read<TrainingBloc>().add(TrainingEventBloc());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TrainingBloc, TrainingState>(
      listener: (context, state) {
        if (state is TrainingFailedStatus) {
          ScaffoldMessenger.of(context)
              .showSnackBar(const SnackBar(content: Text("data")));
        }
      },
      child:
          BlocBuilder<TrainingBloc, TrainingState>(builder: (context, state) {
        if (state is TrainingLoadingState) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else if (state is TrainingSuccessState) {
          final TrainingResponseEntity training = state.trainingData;
          final data = training.data;
          return SingleChildScrollView(
            child: Card(
              child: Column(
                children: data.map((item) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [Expanded(child: Text(item.name))],
                    ),
                  );
                }).toList(),
              ),
            ),
          );
          // print('888888888888:${training.data[0].name}');
        }
        return SizedBox.shrink();
      }),
    );

    // return SingleChildScrollView(
    //   child: BlocBuilder<TrainingBloc, TrainingState>(builder: (context, state) {
    //     if (state is TrainingLoadingState) {
    //       return const Center(
    //         child: CircularProgressIndicator(),
    //       );
    //     } else if (state is TrainingSuccessState) {
    //       final TrainingResponseEntity training = state.trainingData;
    //       return Column(
    //         children: [
    //           const Padding(
    //             padding: EdgeInsets.all(16),
    //             child: Text(
    //               '🏋️ Training Details',
    //               style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
    //             ),
    //           ),
    //           Padding(
    //             padding: EdgeInsets.all(16),
    //             child: Text('Name : ${training.data}'),
    //           )
    //         ],
    //       );
    //     }
    //     else if(state is TrainingFailedStatus) {
    //      return Text(state.trainingError);
    //     }
    //     return SizedBox.shrink();
    //   }),
    // );
  }
}
