import 'package:flutter/material.dart';

class MyButton extends StatefulWidget {
  dynamic backColor;
  dynamic frontColor;
  dynamic title;
  dynamic onTap;

  MyButton({
    super.key,
    required this.title,
    required this.backColor,
    required this.frontColor,
    required this.onTap,
  });

  @override
  State<MyButton> createState() => _MyButtonState();
}

class _MyButtonState extends State<MyButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: widget.backColor,
        foregroundColor: widget.frontColor,
        elevation: 5,
        padding: const EdgeInsets.symmetric(
          horizontal: 30,
          vertical: 15,
        ), // Internal spacing
        textStyle: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ), // Text style
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12), // Rounded corners
        ),
      ),
      onPressed: widget.onTap,
      child: Text(widget.title),
    );
  }
}
