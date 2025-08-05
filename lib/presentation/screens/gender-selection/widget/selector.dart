import 'package:flutter/material.dart';

import 'gender.dart';

class Selector extends StatefulWidget {
  final List<Map<String, dynamic>> listOfSelectingImages;
  final void Function(int) toggleImages;
  final void Function(String) onSelectedGender;

  const Selector(
      {super.key,
      required this.listOfSelectingImages,
      required this.toggleImages,
      required this.onSelectedGender,});

  @override
  State<Selector> createState() => _SelectorState();
}

class _SelectorState extends State<Selector> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 30),
      child: SizedBox(
        height: MediaQuery.of(context).size.height,
        child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: widget.listOfSelectingImages.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () => {
                  widget.toggleImages(index),
                  widget.onSelectedGender(widget.listOfSelectingImages[index]['title']),
                },
                child: Row(
                  children: [
                    Gender(
                      listOfSelectingImages: widget.listOfSelectingImages,
                      index: index,
                    ),
                  ],
                ),
              );
            }),
      ),
    );
  }
}
