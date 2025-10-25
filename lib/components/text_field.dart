import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {

  final TextEditingController controller;
  final String hintText;
  final bool obscurText;

  const MyTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.obscurText
  });

  @override
  Widget build(BuildContext context) {
    // ignore: avoid_unnecessary_containers
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 30.0),
      child: TextField(
          controller: controller,
          obscureText: obscurText,
          decoration: InputDecoration(
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Theme.of(context).colorScheme.secondary),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Theme.of(context).colorScheme.inversePrimary),
            ),
            hintText: hintText,
            hintStyle: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold)
          )
          
      ),
    );
  }
}