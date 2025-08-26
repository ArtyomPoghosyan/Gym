import 'package:flutter/material.dart';

import '../../../../services/hive_helper/hive.dart';
import '../../../../widgets/user_session.dart';

class NameWidget extends StatefulWidget {
  final ValueChanged<bool> onFilledChanged;

  const NameWidget({
    super.key,
    required this.onFilledChanged,
  });

  @override
  State<NameWidget> createState() => _NameWidgetState();
}

class _NameWidgetState extends State<NameWidget> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 60),
      child: TextField(
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey[200],
            hintText: "Type your name",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            )),
        cursorColor: Colors.red,
        style: const TextStyle(color: Colors.black),
        controller: _controller,
        onChanged: (e) {
          widget.onFilledChanged(true);
          // if (widget.name.isNotEmpty) {
          HiveHelper.gymBox.put("name", e);
          UserSession().username = e;
          // }
        },
        // onSubmitted: (value) {
        //   HiveHelper.gymBox.put("name", value);
        // },
      ),
    );
  }
}
