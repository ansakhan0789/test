import 'package:flutter/material.dart';

class TextfieldButton extends StatelessWidget {
  String text;
  TextEditingController controller;
   TextfieldButton({super.key,required this.text, required this.controller});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: 45,
        width: 320,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: Colors.white
        ),
        padding: EdgeInsets.symmetric(horizontal: 8),
        child: TextFormField(
          controller: controller,
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: text,
            hintStyle: TextStyle(color: Colors.blue)
          ),
        ),
      ),
    );
  }
}
