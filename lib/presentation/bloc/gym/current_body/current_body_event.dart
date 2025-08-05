part of 'current_body_bloc.dart';

@immutable
sealed class CurrentBodyEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class CurrentBodyEventBloc extends CurrentBodyEvent {
  final String name;

  CurrentBodyEventBloc({required this.name});

  @override
  List<Object> get props => [name];
}
