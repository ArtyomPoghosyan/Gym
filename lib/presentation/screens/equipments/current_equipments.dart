import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workout/presentation/bloc/gym/equipments/current_equipment/current_equipment_bloc.dart';
import 'package:workout/widgets/current_item.dart';

import '../../../widgets/main_NavBar_screen.dart';

class CurrentEquipments extends StatefulWidget {
  final String name;

  const CurrentEquipments({
    super.key,
    required this.name,
  });

  @override
  State<CurrentEquipments> createState() => _CurrentEquipmentsState();
}

class _CurrentEquipmentsState extends State<CurrentEquipments> {
  @override
  void initState() {
    context
        .read<CurrentEquipmentBloc>()
        .add(CurrenEquimentEventBloc(name: widget.name));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return MainNavbarScreen(
      child: Scaffold(
        body: BlocBuilder<CurrentEquipmentBloc, CurrentEquipmentState>(
            builder: (context, state) {
          if (state is CurrentEquipmentSuccessState) {
            final resp = state.currentEquipment.data;
            return ListView.builder(
                itemCount: resp.length,
                itemBuilder: (context, index) {

                return CurrentItem(item: resp,);
                  return Text("");
                });
          }
          return SizedBox.shrink();
        }),
      ),
      showButtonNavBar: true,
      hasAppBAr: true,
    );
  }
}
