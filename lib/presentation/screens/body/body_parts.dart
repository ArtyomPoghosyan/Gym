import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workout/presentation/bloc/gym/body/body_parts/body_parts_bloc.dart';

import '../../../configs/arr/arr.dart';
import '../../../widgets/card_widget.dart';
import '../../../widgets/main_NavBar_screen.dart';
import 'current_body_part.dart';

class BodyPartsScreen extends StatefulWidget {
  const BodyPartsScreen({super.key});

  @override
  State<BodyPartsScreen> createState() => _BodyPartsScreenState();
}

class _BodyPartsScreenState extends State<BodyPartsScreen> {
  @override
  void initState() {
    context.read<BodyPartsBloc>().add(BodyPartsEventBloc());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MainNavbarScreen(
      hasAppBAr: false,
      showButtonNavBar: true,
      child: BlocListener<BodyPartsBloc, BodyPartsState>(
        listener: (listener, state) {
          if (state is BodyPartsFailedState) {
            ScaffoldMessenger.of(context)
                .showSnackBar(const SnackBar(content: Text("data")));
          }
        },
        child: BlocBuilder<BodyPartsBloc, BodyPartsState>(
            builder: (context, state) {
          if (state is BodyPartsLoadingState) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (state is BodyPartsSuccessState) {
            final resp = state.bodyPart.data;
            return ListView.builder(
                itemCount: resp.length,
                itemBuilder: (context, index) {
                  print(resp[index]);
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => CurrentBodyPart(
                                    name: resp[index].name.toString(),
                                  )));
                    },
                    child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: CardWidget(
                          name: resp[index].name,
                          imageName: bodyPartIcons,
                        )),
                  );
                });
          }
          return const SizedBox.shrink();
        }),
      ),
    );
    // return BlocListener<BodyPartsBloc, BodyPartsState>(
    //   listener: (listener, state) {
    //     if (state is BodyPartsFailedState) {
    //       ScaffoldMessenger.of(context)
    //           .showSnackBar(const SnackBar(content: Text("data")));
    //     }
    //   },
    //   child:
    //       BlocBuilder<BodyPartsBloc, BodyPartsState>(builder: (context, state) {
    //     if (state is BodyPartsLoadingState) {
    //       const Center(
    //         child: CircularProgressIndicator(),
    //       );
    //     } else if (state is BodyPartsSuccessState) {
    //       final resp = state.bodyPart.data;
    //       return ListView.builder(
    //           itemCount: resp.length,
    //           itemBuilder: (context, index) {
    //             print(resp[index]);
    //             return GestureDetector(
    //               onTap: () {
    //                 print(resp[index].name);
    //                 Navigator.push(
    //                     context,
    //                     MaterialPageRoute(
    //                         builder: (context) => CurrentBodyPart(
    //                               name: resp[index].name.toString(),
    //                             )));
    //               },
    //               child: Padding(
    //                 padding: const EdgeInsets.all(4.0),
    //                 child: Card(
    //                   child: Padding(
    //                     padding: const EdgeInsets.all(12.0),
    //                     child: Row(
    //                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //                       children: [
    //                         Text(resp[index].name),
    //                         if (bodyPartIcons
    //                             .containsKey(resp[index].name.toLowerCase()))
    //                           Image.asset(
    //                             bodyPartIcons[resp[index].name].toString(),
    //                             width: 70,
    //                             fit: BoxFit.cover,
    //                           )
    //                       ],
    //                     ),
    //                   ),
    //                 ),
    //               ),
    //             );
    //           });
    //     }
    //     return SizedBox.shrink();
    //   }),
    // );
  }
}
