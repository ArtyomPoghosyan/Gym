part of 'current_exercise_bloc.dart';

@immutable
sealed class CurrentExerciseState extends Equatable {
  @override
  List<Object> get props => [];
}

final class CurrentExerciseInitial extends CurrentExerciseState {}

final class CurrentExerciseLoadingState extends CurrentExerciseState {}

final class CurrentExerciseSuccessState extends CurrentExerciseState {
  late CurrentExerciseEntity currentExerciseEntity;

  CurrentExerciseSuccessState({required this.currentExerciseEntity});

  @override
  List<Object> get props => [currentExerciseEntity];
}

final class CurrentExerciseFailedState extends CurrentExerciseState {
  late String err;

  CurrentExerciseFailedState({required this.err});

  @override
  List<Object> get props => [err];
}
