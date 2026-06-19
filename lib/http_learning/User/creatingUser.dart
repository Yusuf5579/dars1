import 'package:flutter/material.dart';

class Creatinguser extends StatelessWidget {
  final String hint;
  final TextEditingController controller;

  const Creatinguser({super.key, required this.hint, required this.controller});
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
        ),
        hintText: hint,
      ),
    );
  }
}
