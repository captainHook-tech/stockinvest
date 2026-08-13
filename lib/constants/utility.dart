import 'package:flutter/material.dart';

class MyUtility {
  static String API_KEY ="d9s41a9r01qoo7o6mmngd9s41a9r01qoo7o6mmo0";

  static String OPENAI_KEY = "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";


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


// echo "# stockinvest" >> README.md
// git init
// git add README.md
// git commit -m "first commit"
// git branch -M main
// git remote add origin https://github.com/captainHook-tech/stockinvest.git
// git push -u origin main