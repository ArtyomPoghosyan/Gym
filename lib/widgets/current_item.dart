import 'package:flutter/material.dart';
import 'package:workout/common/utils.dart';

import '../domain/entities/equipments/current_equipment/equipment_data.dart';

class CurrentItem extends StatefulWidget {
  final dynamic item;

  const CurrentItem({super.key, required this.item});

  @override
  State<CurrentItem> createState() => _CurrentItemState();
}

class _CurrentItemState extends State<CurrentItem> {
  @override
  Widget build(BuildContext context) {
    if (widget.item is List<EquipmentDataEntity>) {
      final List<EquipmentDataEntity> listOfItems = widget.item;

      return SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: listOfItems.map((item) {
            return Container(
              width: double.infinity,
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(
                    'https://corsproxy.io/?${item.gifUrl}',
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: Text(capitalize(item.name),
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Target Muscles:",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 18)),
                        ...item.targetMuscles.map((item) => Text(item))
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Body Parts:",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 18)),
                        ...item.bodyParts.map((item) => Text(item))
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Equipments:",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 18)),
                        ...item.equipments.map((item) => Text(item))
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Secondary Muscles:",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 18)),
                        ...item.secondaryMuscles.map((item) => Text(item))
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 6),
                          const Text("Instructions:",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 18)),
                          ...item.instructions.map(
                            (instruction) => Text("• $instruction"),
                          ),
                        ],
                      )),
                ],
              ),
            );
          }).toList(),
        ),
      );
    } else {
      return SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Center(
            child: SizedBox(
              height: 200,
              width: 200,
              child: Image.network(
                'https://corsproxy.io/?${widget.item.gifUrl}',
              ),
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          Center(
            child: Text(capitalize(widget.item.name),
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          ),
          const SizedBox(
            height: 8,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Target Muscles :",
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                const SizedBox(
                  height: 3,
                ),
                ...widget.item.targetMuscles.map(
                  (item) => Text(item),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Body part : ",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(
                  height: 3,
                ),
                ...widget.item.bodyParts.map(
                  (item) => Text(item),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Equipments : ",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(
                  height: 3,
                ),
                ...widget.item.equipments.map(
                  (item) => Text(item),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Secondary Muscles : ",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(
                  height: 3,
                ),
                ...widget.item.secondaryMuscles.map(
                  (item) => Text(item),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Instructions : ",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(
                  height: 3,
                ),
                ...widget.item.instructions.map(
                  (item) => Text(item),
                )
              ],
            ),
          ),
        ]),
      );
    }
  }
}
