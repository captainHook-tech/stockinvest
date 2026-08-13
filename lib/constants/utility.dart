import 'package:flutter/material.dart';

class MyUtility {

  static String API_KEY ="API_KEY";


  static String OPENAI_KEY = "API_KEY";


  static changePage(dynamic context, dynamic screen) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
  }

  static replacePage(dynamic context, dynamic screen) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
  }
}


