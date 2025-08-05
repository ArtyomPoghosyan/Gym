part of 'current_exercise_bloc.dart';

@immutable
sealed class CurrentExerciseEvent extends Equatable {
  @override
  List<Object> get props => [];
}

final class CurrentExerciseEventBloc extends CurrentExerciseEvent {
  final String exerciseId;

  CurrentExerciseEventBloc({ required this.exerciseId});

  @override
  List<Object> get props => [exerciseId];
}
