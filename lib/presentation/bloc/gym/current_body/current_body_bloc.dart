import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

import '../../../../domain/entities/body/current_body/current_body.dart';
import '../../../../domain/interface/IBody/ICurrentBodyPart.dart';

part 'current_body_event.dart';
part 'current_body_state.dart';

class CurrentBodyBloc extends Bloc<CurrentBodyEvent, CurrentBodyState> {
  final ICurrentbodypart currentbodypart;

  CurrentBodyBloc(this.currentbodypart) : super(CurrentBodyInitial()) {
    on<CurrentBodyEvent>((event, emit) async {
      emit(CurrentBodyLoadingState());
      try {
        final resp = await currentbodypart.fetchCurrentBodyPart((event as CurrentBodyEventBloc).name);
        print('$resp kkkkkkkkkkkk');
        emit(CurrentBodySuccessState(currentBodyData: resp));
      } catch (e, stack) {
        print("Error fetching data: $e");
        print("Stack trace: $stack");
        emit(CurrentBodyFailedState(currentBodyError: e.toString()));
      }
    });
  }
}
