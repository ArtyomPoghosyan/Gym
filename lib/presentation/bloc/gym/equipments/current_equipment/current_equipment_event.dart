part of 'current_equipment_bloc.dart';

@immutable
sealed class CurrentEquipmentEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class CurrenEquimentEventBloc extends CurrentEquipmentEvent {
  final String name;

  CurrenEquimentEventBloc({required this.name});

  @override
  List<Object> get props => [name];
}
