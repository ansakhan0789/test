import 'package:flutter/material.dart';


class TextfeildButton extends StatelessWidget {
  String text;
  TextEditingController controller;
   TextfeildButton({super.key,required this.text,required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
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
            hintStyle: TextStyle(color: Colors.grey)
        ),
      ),
    );
  }
}
