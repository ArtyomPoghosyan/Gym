import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workout/presentation/bloc/gym/equipments/equipments_bloc.dart';
import 'package:workout/presentation/screens/equipments/current_equipments.dart';
import 'package:workout/widgets/card_widget.dart';

import '../../../configs/arr/arr.dart';
import '../../../widgets/main_NavBar_screen.dart';

class EquipmentScreen extends StatefulWidget {
  const EquipmentScreen({super.key});

  @override
  State<EquipmentScreen> createState() => _EquipmentScreenState();
}

class _EquipmentScreenState extends State<EquipmentScreen> {
  @override
  void initState() {
    super.initState();
    context.read<EquipmentsBloc>().add(EquipmentsEventBloc());

  }

  @override
  Widget build(BuildContext context) {
    return MainNavbarScreen(
      showButtonNavBar: true,
      child: Scaffold(
        body: BlocBuilder<EquipmentsBloc, EquipmentsState>(
          builder: (context, state) {
            if (state is EquipmentsLoadingState) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            } else if (state is EquipmentsSuccessState) {
              final resp = state.equipments.data;
              return ListView.builder(
                  itemCount: resp.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => CurrentEquipments(
                                        name: resp[index].name.toString(),
                                      )));
                        },
                        child: CardWidget(
                            name: resp[index].name,
                            imageName: equipmentsArrIcons));
                  });
            } else if (state is EquipmentsFailedState) {
              return Text(state.equipmentError);
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
