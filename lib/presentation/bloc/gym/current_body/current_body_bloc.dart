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
    on<CurrentBodyEventBloc>((event, emit) async {
      emit(CurrentBodyLoadingState());
      try {
        final resp = await currentbodypart.fetchCurrentBodyPart(event.name, 1);
        emit(CurrentBodySuccessState(currentBodyData: resp));
      } catch (e) {
        emit(CurrentBodyFailedState(currentBodyError: e.toString()));
      }
    });

    on<LoadMoreCurrentBodyEvent>((event, emit) async {
      if (state is CurrentBodySuccessState) {
        final currentState = state as CurrentBodySuccessState;
       try{
         final resp = await currentbodypart.fetchNextPage(event.nextPageUrl);
         final updateList = List.of(currentState.currentBodyData.data)..addAll(resp.data);
         final updatedData = currentState.currentBodyData.copyWith(
           data: updateList,
           metadata: resp.metadata
         );
         emit(CurrentBodySuccessState(currentBodyData: updatedData));
       }
       catch(e){
         emit(CurrentBodyFailedState(currentBodyError: e.toString()));
       }
      }
    });
  }
}
