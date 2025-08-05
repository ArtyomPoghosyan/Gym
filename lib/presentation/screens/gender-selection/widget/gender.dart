import 'package:flutter/material.dart';

class Gender extends StatefulWidget {
  final List listOfSelectingImages;
  final int index;

  const Gender(
      {super.key, required this.listOfSelectingImages, required this.index});

  @override
  State<Gender> createState() => _GenderState();
}

class _GenderState extends State<Gender> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 30),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
              width: 3,
              color: widget.listOfSelectingImages[widget.index]["hasBorder"]
                  ? Colors.green
                  : Colors.transparent),
        ),
        width: 170,
        height: 250,
        child: Container(
            child: Image.asset(
          widget.listOfSelectingImages[widget.index]["images"],
          fit: BoxFit.fill,

        ),),

      ),

    );

  }
}
