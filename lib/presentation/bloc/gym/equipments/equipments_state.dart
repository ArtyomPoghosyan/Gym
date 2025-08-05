part of 'equipments_bloc.dart';

@immutable
sealed class EquipmentsState extends Equatable {
  @override
  List<Object> get props => [];
}

final class EquipmentsInitial extends EquipmentsState {}

final class EquipmentsLoadingState extends EquipmentsState {
}

final class EquipmentsSuccessState extends EquipmentsState {
  late EquipmentsEntity equipments;

  EquipmentsSuccessState({required this.equipments});

  @override
  List<Object> get props => [equipments];
}

final class EquipmentsFailedState extends EquipmentsState {
  late String equipmentError;

  EquipmentsFailedState({required this.equipmentError});

  @override
  List<Object> get props => [equipmentError];
}
