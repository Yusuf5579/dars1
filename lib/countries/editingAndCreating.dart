import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Editingandcreating extends StatelessWidget {
  const Editingandcreating({
    super.key,
    required this.controller,
    required this.hint,
  });
  final TextEditingController controller;
  final String hint;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        hintText: hint
      ),
    );
  }
}
