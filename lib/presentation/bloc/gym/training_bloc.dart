import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:workout/domain/entities/trainings/training_response/training_response.dart';

import '../../../domain/entities/trainings/trainings/trainings.dart';
import '../../../domain/interface/trainings/ITrainings.dart';

part 'training_event.dart';
part 'training_state.dart';

class TrainingBloc extends Bloc<TrainingEvent, TrainingState> {
  final ITrainings itrainings;

  TrainingBloc(this.itrainings) : super(TrainingInitial()) {
    on<TrainingEvent>((event, emit) async {
      emit(TrainingLoadingState());
      try {
        print('try ----- :');
        final resp = await itrainings.fetchTraining();
        print('$resp tryyyyyyy');
        emit(TrainingSuccessState(trainingData: resp ));
      } catch (err) {
        print('$err errrrorrr');
        emit(TrainingFailedStatus(trainingError: err.toString()));
      }
    });
  }
}
