part of 'current_equipment_bloc.dart';

@immutable
sealed class CurrentEquipmentState extends Equatable {
  @override
  List<Object> get props => [];
}

final class CurrentEquipmentInitial extends CurrentEquipmentState {}

final class CurrentEquipmentLoadingState extends CurrentEquipmentState {}

final class CurrentEquipmentSuccessState extends CurrentEquipmentState {
  late CurrentEquipmentEntity currentEquipment;

  CurrentEquipmentSuccessState({required this.currentEquipment});

  @override
  List<Object> get props => [currentEquipment];
}

final class CurrentEquipmentFailedState extends CurrentEquipmentState {
  late String currentEquipmentError;

  CurrentEquipmentFailedState({required this.currentEquipmentError});

  @override
  List<Object> get props => [currentEquipmentError];
}
