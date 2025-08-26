import 'dart:async';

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
  late ScrollController _scrollController;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()
      ..addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<CurrentEquipmentBloc>()
          .add(CurrenEquimentEventBloc(name: widget.name));
    });
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 50), () async {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        final state = context
            .read<CurrentEquipmentBloc>()
            .state;
        if (state is CurrentEquipmentSuccessState &&
            state.currentEquipment.metadata.nextPage != null) {
          final nextPage = state.currentEquipment.metadata.nextPage!;


          context.read<CurrentEquipmentBloc>().add(
              LoadMorePage(nextUrl: nextPage));
        }
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MainNavbarScreen(
      child: Scaffold(
        body: BlocBuilder<CurrentEquipmentBloc, CurrentEquipmentState>(
            builder: (context, state) {
              if (state is CurrentEquipmentLoadingState) {
                return const Center(child: CircularProgressIndicator(),);
              }
              else if (state is CurrentEquipmentSuccessState) {
                final resp = state.currentEquipment.data;
                return ListView.builder(
                    controller: _scrollController,
                    itemCount: resp.length,
                    itemBuilder: (context, index) {
                      return CurrentItem(
                        item: resp[index],
                      );
                    });
              }
              else if (state is CurrentEquipmentFailedState) {
                return Center(child: Text(state.currentEquipmentError),);
              }
              return SizedBox.shrink();
            }),
      ),
      showButtonNavBar: true,
      hasAppBAr: true,
    );
  }
}
