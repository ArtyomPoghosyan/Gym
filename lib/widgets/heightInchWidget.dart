import 'package:flutter/material.dart';
import 'package:workout/presentation/screens/current-height/widget/height_inches.dart';

class HeightInInches extends StatefulWidget {

  final bool isDarkTheme;

  const HeightInInches({required this.isDarkTheme, super.key});

  @override
  State<HeightInInches> createState() => HeightInInchesState();
}