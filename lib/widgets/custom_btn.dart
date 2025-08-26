import 'package:flutter/material.dart';

class CustomBtn extends StatefulWidget {
  final String btnText;
  final VoidCallback? handleBtn;
  const CustomBtn({super.key, required this.btnText, required this.handleBtn});

  @override
  State<CustomBtn> createState() => _CustomBtnState();
}

class _CustomBtnState extends State<CustomBtn> {
  // final isEnable=false;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
          minimumSize: WidgetStateProperty.all(const Size(200, 50)),
          shape: WidgetStateProperty.all(RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6)))),
      onPressed: widget.handleBtn,
      child: Text(
      widget.btnText,
      style: const TextStyle(
          color: Colors.green,
          fontWeight: FontWeight.w600,
          fontSize: 16),
    ));
  }
}
