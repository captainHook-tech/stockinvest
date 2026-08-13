import 'package:flutter/material.dart';

class MyInput extends StatelessWidget {
  String hint;
  bool isPassword;
  MyInput({required this.hint, required this.isPassword, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      //margin: EdgeInsets.all(20),
      //margin: EdgeInsets.fromLTRB(30, 10, 30, 10),
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 30),
      child: TextField(
        obscureText: isPassword,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.red,
          fontSize: 20,
        ),
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.blue),
            borderRadius: BorderRadius.circular(20),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.yellow),
            borderRadius: BorderRadius.circular(20),
          ),
          // border: OutlineInputBorder(
          //   borderRadius: BorderRadius.circular(20),
          // ),
          hint: Text(hint),
          hintStyle: TextStyle(
            color: Colors.yellow,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
