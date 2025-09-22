import 'package:flutter/material.dart';

Widget myTextField(
  String label,
  TextEditingController controller,
  Function(String) onchanged,
) {
  return TextField(
    controller: controller,
    decoration: InputDecoration(
      labelText: label,
      // Change this to any color
      border: const OutlineInputBorder(
        borderSide: BorderSide(color: Colors.black, width: 3),
      ),
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Colors.blue, width: 3),
      ),
    ),
    onChanged: onchanged,
  );
}
