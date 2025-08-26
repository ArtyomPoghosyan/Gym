part of 'current_body_bloc.dart';

@immutable
sealed class CurrentBodyState extends Equatable {
  @override
  List<Object> get props => [];
}

final class CurrentBodyInitial extends CurrentBodyState {}

final class CurrentBodyLoadingState extends CurrentBodyState {}


final class CurrentBodySuccessState extends CurrentBodyState {
  late CurrentBodyEntities currentBodyData ;

  CurrentBodySuccessState({required this.currentBodyData});

  @override
  List<Object> get props => [currentBodyData];

}

final class CurrentBodyFailedState extends CurrentBodyState {
  late String currentBodyError;

  CurrentBodyFailedState({required this.currentBodyError});

  @override
  List<Object> get props => [currentBodyError];
}
