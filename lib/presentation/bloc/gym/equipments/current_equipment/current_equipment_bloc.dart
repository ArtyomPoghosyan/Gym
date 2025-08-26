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
    on<CurrenEquimentEventBloc>((event, emit) async {
      emit(CurrentEquipmentLoadingState());
      try {
        final resp = await currentEquipment
            .fetchCurrentEquipments(event.name);
        emit(CurrentEquipmentSuccessState(currentEquipment: resp));
      } catch (e) {
        emit(CurrentEquipmentFailedState(currentEquipmentError: e.toString()));
      }
    });
    on<LoadMorePage>((event, emit) async {
      if (state is CurrentEquipmentSuccessState) {
        final currentState = state as CurrentEquipmentSuccessState;
        try {
          final resp =
              await currentEquipment.fetchEquipmentNextPage(event.nextUrl);
          final updatedList = List.of(currentState.currentEquipment.data)
            ..addAll(resp.data);
          final mergedList = currentState.currentEquipment.copyWith(
            data: updatedList,
            metadata: resp.metadata,
          );
          emit(CurrentEquipmentSuccessState(currentEquipment: mergedList));
        } catch (e) {
          emit(
              CurrentEquipmentFailedState(currentEquipmentError: e.toString()));
        }
      }
    });
  }
}
