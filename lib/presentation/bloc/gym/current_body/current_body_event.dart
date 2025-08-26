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

final class LoadMoreCurrentBodyEvent extends CurrentBodyEvent {
  final String nextPageUrl;
  LoadMoreCurrentBodyEvent({required this.nextPageUrl}){
    print('$nextPageUrl 88888');
  }

  @override
  List<Object> get props => [nextPageUrl];
}

