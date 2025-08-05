import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

import '../../../../../domain/entities/equipments/current_equipment/current_equipment.dart';
import '../../../../../domain/interface/equipments/current_equipment.dart';

part 'current_equipment_event.dart';
part 'current_equipment_state.dart';

class CurrentEquipmentBloc
    extends Bloc<CurrentEquipmentEvent, CurrentEquipmentState> {
  final ICurrentEquipment currentEquipment;

  CurrentEquipmentBloc(this.currentEquipment)
      : super(CurrentEquipmentInitial()) {
    on<CurrentEquipmentEvent>((event, emit) async {
      emit(CurrentEquipmentLoadingState());
      try {
        final resp = await currentEquipment
            .fetchCurrentEquipments((event as CurrenEquimentEventBloc).name);
        emit(CurrentEquipmentSuccessState(currentEquipment: resp));
      } catch (e) {
        emit(CurrentEquipmentFailedState(currentEquipmentError: e.toString()));
      }
    });
  }
}
