import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:workout/data/repository/equipments/equipments_impl.dart';
import 'package:workout/domain/interface/equipments/equipments.dart';

import '../../../../domain/entities/equipments/equipments_entity.dart';

part 'equipments_event.dart';
part 'equipments_state.dart';

class EquipmentsBloc extends Bloc<EquipmentsEvent, EquipmentsState> {
  final IEquipments equipmentsImpl;
  EquipmentsBloc(this.equipmentsImpl) : super(EquipmentsInitial())  {
    on<EquipmentsEvent>((event, emit)async {
      emit(EquipmentsLoadingState());
      try {
        final resp = await equipmentsImpl.fetchEquipments();
        emit(EquipmentsSuccessState(equipments: resp));
      } catch (e) {
        emit(EquipmentsFailedState(equipmentError: e.toString()));
      }
    });
  }
}
