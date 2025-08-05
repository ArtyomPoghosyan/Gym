part of 'body_parts_bloc.dart';

@immutable
sealed class BodyPartsState extends Equatable {
  @override
  List<Object> get props => [];
}

final class BodyPartsInitial extends BodyPartsState {}

final class BodyPartsLoadingState extends BodyPartsState {}

final class BodyPartsSuccessState extends BodyPartsState {
  late BodyPartEntities bodyPart;

  BodyPartsSuccessState({required this.bodyPart});

  @override
  List<Object> get props => [bodyPart];
}

final class BodyPartsFailedState extends BodyPartsState {
  late String bodyPartsError;

  BodyPartsFailedState({required this.bodyPartsError});

  @override
  List<Object> get props => [bodyPartsError];
}
