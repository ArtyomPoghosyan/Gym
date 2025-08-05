import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:workout/domain/entities/body/body_part/body_part.dart';
import 'package:workout/domain/interface/IBody/iBody.dart';

part 'body_parts_event.dart';
part 'body_parts_state.dart';

class BodyPartsBloc extends Bloc<BodyPartsEvent, BodyPartsState> {
  final IBody bodyPart;

  BodyPartsBloc(this.bodyPart) : super(BodyPartsInitial()) {
    on<BodyPartsEvent>((event, emit) async {
      emit(BodyPartsLoadingState());
      try {
        final resp = await bodyPart.fetchBodyParts();
        emit(BodyPartsSuccessState(bodyPart: resp));
      } catch (e) {
        emit(BodyPartsFailedState(bodyPartsError: e.toString()));
      }
      // TODO: implement event handler
    });
  }
}
