import 'package:flutter/material.dart';

class CardWidget extends StatelessWidget {
  final String name;
  final Map<String,dynamic>imageName;

  const CardWidget({
    super.key,
    required this.name,
    required this.imageName,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(name),
            if (imageName
                .containsKey(name.toLowerCase()))
              SizedBox(
                width: 100,
                child: Image.asset(
                  imageName[name].toString(),
                  width: 70,
                  fit: BoxFit.cover,
                ),
              )
          ],
        ),
      ),
    );

  }
}
