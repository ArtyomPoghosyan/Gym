import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workout/data/repository/body_impl/body_impl.dart';
import 'package:workout/data/repository/equipments/currentEquipment_impl.dart';
import 'package:workout/data/repository/equipments/equipments_impl.dart';
import 'package:workout/data/repository/exercise_impl/exercise_impl.dart';
import 'package:workout/data/repository/trainings/trainings_impl.dart';
import 'package:workout/domain/interface/IBody/iBody.dart';
import 'package:workout/domain/interface/equipments/current_equipment.dart';
import 'package:workout/domain/interface/equipments/equipments.dart';
import 'package:workout/domain/interface/trainings/ITrainings.dart';
import 'package:workout/presentation/bloc/gym/body/body_parts/body_parts_bloc.dart';
import 'package:workout/presentation/bloc/gym/current_body/current_body_bloc.dart';
import 'package:workout/presentation/bloc/gym/equipments/current_equipment/current_equipment_bloc.dart';
import 'package:workout/presentation/bloc/gym/equipments/equipments_bloc.dart';
import 'package:workout/presentation/bloc/gym/exercise/current_exercise_bloc.dart';
import 'package:workout/presentation/bloc/gym/training_bloc.dart';
import 'package:workout/presentation/screens/age/age-screen.dart';
import 'package:workout/presentation/screens/body/body_parts.dart';
import 'package:workout/presentation/screens/body/current_body_part.dart';
import 'package:workout/presentation/screens/current-height/height_screen.dart';
import 'package:workout/presentation/screens/current-wieght/weight_screen.dart';
import 'package:workout/presentation/screens/current-wieght/widget/linearGuage.dart';
import 'package:workout/presentation/screens/equipments/equipment_screen.dart';
import 'package:workout/presentation/screens/experienced/experienced.dart';
import 'package:workout/presentation/screens/focus/focus.dart';
import 'package:workout/presentation/screens/gender-selection/gender_selector.dart';
import 'package:workout/presentation/screens/goal/goal.dart';
import 'package:workout/presentation/screens/initial/initial_screen.dart';
import 'package:workout/presentation/screens/name/name_screen.dart';
import 'package:workout/presentation/screens/trainings/training.dart';
import 'package:workout/presentation/screens/user_info/user_info.dart';
// import 'package:workout/presentation/user_info/user_info.dart';
// import 'package:workout/presentation/user_info/widget/user_widget.dart';
import 'package:workout/widgets/stepsWidget.dart';

import 'data/repository/body_impl/body_part_impl.dart';
import 'domain/interface/IBody/ICurrentBodyPart.dart';
import 'domain/interface/exercise/IExercise.dart';

class AppManager extends StatelessWidget {
  const AppManager({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(

      providers: [
        RepositoryProvider<ITrainings>(create: (context)=>TrainingsImpl()),
        RepositoryProvider<IBody>(create: (context)=>BodyImpl()),
        RepositoryProvider<ICurrentbodypart>(create: (context)=>BodyPartImpl()),
        RepositoryProvider<IExercise>(create: (context)=>ExerciseImpl()),
        RepositoryProvider<IEquipments>(create: (context)=>EquipmentsImpl()),
        RepositoryProvider<ICurrentEquipment>(create: (context)=>CurrentequipmentImpl()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context)=> TrainingBloc(RepositoryProvider.of(context))),
          BlocProvider(create: (context)=> BodyPartsBloc(RepositoryProvider.of(context))),
          BlocProvider(create: (context)=> CurrentBodyBloc(RepositoryProvider.of(context))),
          BlocProvider(create: (context)=> CurrentExerciseBloc(RepositoryProvider.of(context))),
          BlocProvider(create: (context)=> EquipmentsBloc(RepositoryProvider.of(context))),
          BlocProvider(create: (context)=> CurrentEquipmentBloc(RepositoryProvider.of(context))),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
          ),
          // home:  InitialScreen(),
          // home:  FocusScreen(),
          // home:EquipmentScreen(),
          // home:  NameScreen(),
          home:  BodyPartsScreen(),
        ),
      ),
    );
  }
}