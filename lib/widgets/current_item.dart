import 'package:flutter/material.dart';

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
                  Text(item.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text("Target Muscles: ${item.targetMuscles.join(', ')}"),
                  Text("Body Parts: ${item.bodyParts.join(', ')}"),
                  Text("Equipments: ${item.equipments.join(', ')}"),
                  Text("Secondary Muscles: ${item.secondaryMuscles.join(', ')}"),
                  const SizedBox(height: 8),
                  const Text("Instructions:", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  ...item.instructions.map((instruction) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text("• $instruction"),
                  )),
                ],
              ),
            );
          }).toList(),
        ),
      );
    }
    else{
      return SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: SizedBox(
                height: 200,
                width: 200,
                child: Image.network(
                  'https://corsproxy.io/?${widget.item.gifUrl}',
                ),
              ),
            ),
            Text(widget.item.name,
                style:
                const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(
              height: 30,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "TargetMuscles: ",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 18),
                        ),
                        ...List.generate(widget.item.targetMuscles.length,
                                (index) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(widget.item.targetMuscles[index]),
                                    ],
                                  ),
                                ],
                              );
                            })
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Body part: ",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 18),
                        ),
                        ...List.generate(widget.item.bodyParts.length, (index) {
                          return Row(
                            children: [
                              Text(widget.item.bodyParts[index]),
                            ],
                          );
                        }),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Equipments: ",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 18),
                        ),
                        ...List.generate(widget.item.equipments.length, (index) {
                          return Text(widget.item.equipments[index]);
                        }),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Secondary Muscles: "),
                          ...List.generate(widget.item.secondaryMuscles.length,
                                  (index) {
                                return Text(widget.item.secondaryMuscles[index]);
                              }),
                        ]),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Instructions:",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 18),
                        ),
                        const SizedBox(height: 10),
                        ...List.generate(widget.item.instructions.length,
                                (index) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 6),
                                child: Text(
                                    "• ${widget.item.instructions[index]}"),
                              );
                            }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

  }
}
