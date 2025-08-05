import 'package:flutter/material.dart';

import '../services/hive_helper/hive.dart';

class ListTileCard extends StatefulWidget {
  final List listItem;
  final bool isExperienced;

  const ListTileCard({
    super.key,
    required this.listItem,
    required this.isExperienced,
  });

  @override
  State<ListTileCard> createState() => _ListTileCardState();
}

class _ListTileCardState extends State<ListTileCard> {
  int itemIndex = -1;

  void handleExperience(int num) {
    setState(() {
      itemIndex = num;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: widget.listItem.length,
        itemBuilder: (context, index) {
          final listItems = widget.listItem;
          final experienced = listItems[index];
          final selectedItem = index == itemIndex;
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: GestureDetector(
              onTap: () =>
              {
                handleExperience(index),
                print(experienced),
                widget.isExperienced == true ? HiveHelper.gymBox.put(
                    "experienced", experienced): HiveHelper.gymBox.put(
                    "equipment", experienced),
              },
              child: ListTile(
                shape: RoundedRectangleBorder(
                    side: BorderSide(
                      color: selectedItem ? Colors.green : Colors.white,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(12)),
                title: Text(experienced['title']),
                subtitle: Text(experienced['description']),
                trailing: Image.asset(
                  experienced['image'],
                  color: Colors.red,
                ),
              ),
            ),
          );
        });
  }
}
