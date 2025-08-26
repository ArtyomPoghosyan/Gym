import 'package:flutter/material.dart';
import 'package:workout/presentation/screens/body/body_parts.dart';
import 'package:workout/presentation/screens/equipments/equipment_screen.dart';
import 'package:workout/widgets/user_session.dart';

class MainNavbarScreen extends StatelessWidget {
  final bool hasAppBAr;
  final Widget child;
  final bool showButtonNavBar;

  const MainNavbarScreen({
    super.key,
    required this.child,
    this.showButtonNavBar = false,
    this.hasAppBAr = false,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: hasAppBAr
          ? AppBar(
              automaticallyImplyLeading: true,
              centerTitle: true,
              title: Text(UserSession().username ?? "Sportsmen"),
            )
          : null,
      body: child,
      bottomNavigationBar: showButtonNavBar
          ? BottomAppBar(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  IconButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const BodyPartsScreen()));
                      },
                      icon: Icon(Icons.home)),
                  IconButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const EquipmentScreen()));
                      },
                      icon: Icon(Icons.settings)),
                ],
              ),
            )
          : null,
    );
  }
}
