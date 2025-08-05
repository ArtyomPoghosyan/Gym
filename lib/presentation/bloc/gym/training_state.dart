part of 'training_bloc.dart';

@immutable
sealed class TrainingState extends Equatable {
  @override
  List<Object> get props => [];
}

final class TrainingInitial extends TrainingState {}

final class TrainingLoadingState extends TrainingState {}

final class TrainingSuccessState extends TrainingState {
  late TrainingResponseEntity trainingData;

  TrainingSuccessState({required this.trainingData});

  @override
  List<Object> get props => [trainingData];
}

final class TrainingFailedStatus extends TrainingState {
  late String trainingError;

  TrainingFailedStatus({required this.trainingError});

  @override
  List<Object> get props => [trainingError];
}
