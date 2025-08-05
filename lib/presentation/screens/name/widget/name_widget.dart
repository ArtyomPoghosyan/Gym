import 'package:flutter/material.dart';

import '../../../../services/hive_helper/hive.dart';
import '../../../../widgets/user_session.dart';

class NameWidget extends StatefulWidget {


  const NameWidget({
    super.key,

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
        controller: _controller,
        onChanged: (e) {
          // if (widget.name.isNotEmpty) {
            HiveHelper.gymBox.put("name", e);
            UserSession().username=e;
          // }
        },
        // onSubmitted: (value) {
        //   HiveHelper.gymBox.put("name", value);
        // },
      ),
    );
  }
}
