import 'package:flutter/cupertino.dart';
import 'package:workout/presentation/screens/current-height/height_screen.dart';
import 'package:workout/presentation/screens/current-height/widget/height_cm.dart';

class HeightInCm extends StatefulWidget {
  final bool isDarkTheme;

  const HeightInCm({required this.isDarkTheme, super.key});

  @override
  HeightInCmState createState() => HeightInCmState();
}