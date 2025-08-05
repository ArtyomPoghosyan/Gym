import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

import '../../../../data/repository/exercise_impl/exercise_impl.dart';
import '../../../../domain/entities/exercise/current_exercise.dart';

part 'current_exercise_event.dart';
part 'current_exercise_state.dart';

class CurrentExerciseBloc
    extends Bloc<CurrentExerciseEvent, CurrentExerciseState> {
  final ExerciseImpl exerciseImpl;

  CurrentExerciseBloc(this.exerciseImpl) : super(CurrentExerciseInitial()) {
    on<CurrentExerciseEvent>((event, emit) async {
      emit(CurrentExerciseLoadingState());

      try {
        print(event);
        final resp = await exerciseImpl.fetchCurrentExercise((event as CurrentExerciseEventBloc).exerciseId);
        print(resp);
        emit(CurrentExerciseSuccessState(currentExerciseEntity: resp));
      }catch (e, stack) {
        print("Error fetching data: $e");
        print("Stack trace: $stack");
        emit(CurrentExerciseFailedState( err: e.toString()));
      }
    });
  }
}
