import 'package:flutter/material.dart';

class MyBox extends StatelessWidget {
  String title;
  MyBox({required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blue,
        border: Border.all(width: 2, color: Colors.red),
        //borderRadius: BorderRadius.all(Radius.circular(25)),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.white,
          fontSize: 20.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
