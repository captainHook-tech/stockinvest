import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'welcome_screen.dart';
import 'home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SharedPreferences prefs =
  await SharedPreferences.getInstance();

  bool loggedIn =
      prefs.getBool("loggedIn") ?? false;

  String name =
      prefs.getString("name") ?? "";

  runApp(
    StockInvest(
      loggedIn: loggedIn,
      name: name,
    ),
  );
}

class StockInvest extends StatelessWidget {
  bool loggedIn;
  String name;

  StockInvest({
    required this.loggedIn,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: loggedIn
          ? HomeScreen(name: name)
          : WelcomeScreen(),
    );
  }
}