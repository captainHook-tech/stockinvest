import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login_screen.dart';

class SetPreferences extends StatefulWidget {
  String name;
  String email;
  String password;

  SetPreferences({
    required this.name,

    required this.email,

    required this.password,
  });

  @override
  State<SetPreferences> createState() => _SetPreferencesState();
}

class _SetPreferencesState extends State<SetPreferences> {
  TextEditingController budgetController = TextEditingController();

  String risk = "";

  String goal = "";

  String duration = "";

  String industry = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F8FC),

      appBar: AppBar(
        title: Text("Set Preferences"),

        backgroundColor: Color(0xFF081F4D),

        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 30),

            Text(
              "Set Your Preferences",

              style: TextStyle(
                fontSize: 28,

                fontWeight: FontWeight.bold,

                color: Color(0xFF081F4D),
              ),
            ),

            SizedBox(height: 8),

            Text(
              "Personalize your investment profile",

              style: TextStyle(color: Colors.grey),
            ),

            SizedBox(height: 35),

            // BUDGET
            heading("Investment Budget"),

            Container(
              margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),

              child: TextField(
                controller: budgetController,

                keyboardType: TextInputType.number,

                decoration: InputDecoration(
                  hintText: "Example: 10000",

                  prefixIcon: Icon(Icons.attach_money),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),

            SizedBox(height: 20),

            // RISK
            heading("Risk Level"),

            SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

              children: [
                optionButton("Low", risk, "risk"),

                optionButton("Medium", risk, "risk"),

                optionButton("High", risk, "risk"),
              ],
            ),

            SizedBox(height: 30),

            // GOAL
            heading("Investment Goal"),

            SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

              children: [
                optionButton("Growth", goal, "goal"),

                optionButton("Income", goal, "goal"),

                optionButton("Saving", goal, "goal"),
              ],
            ),

            SizedBox(height: 30),

            // DURATION
            heading("Investment Duration"),

            SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

              children: [
                optionButton("1 Year", duration, "duration"),

                optionButton("3 Years", duration, "duration"),

                optionButton("5+ Years", duration, "duration"),
              ],
            ),

            SizedBox(height: 30),

            // INDUSTRY
            heading("Preferred Industry"),

            SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

              children: [
                optionButton("Technology", industry, "industry"),

                optionButton("Healthcare", industry, "industry"),
              ],
            ),

            SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

              children: [
                optionButton("Finance", industry, "industry"),

                optionButton("Energy", industry, "industry"),
              ],
            ),

            SizedBox(height: 35),

            // SAVE
            Container(
              width: double.infinity,

              margin: EdgeInsets.symmetric(horizontal: 30),

              child: ElevatedButton(
                onPressed: () async {
                  String budget = budgetController.text;

                  if (budget.isEmpty ||
                      risk.isEmpty ||
                      goal.isEmpty ||
                      duration.isEmpty ||
                      industry.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Please select all preferences")),
                    );
                  } else {
                    SharedPreferences prefs =
                        await SharedPreferences.getInstance();

                    await prefs.setString("name", widget.name);

                    await prefs.setString("email", widget.email);

                    await prefs.setString("password", widget.password);

                    await prefs.setString("budget", budget);

                    await prefs.setString("risk", risk);

                    await prefs.setString("goal", goal);

                    await prefs.setString("duration", duration);

                    await prefs.setString("industry", industry);

                    await prefs.setBool("accountCreated", true);

                    Navigator.pushReplacement(
                      context,

                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  }
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF081F4D),

                  foregroundColor: Colors.white,

                  padding: EdgeInsets.all(18),
                ),

                child: Text("SAVE PREFERENCES"),
              ),
            ),

            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget heading(String text) {
    return Container(
      width: double.infinity,

      margin: EdgeInsets.symmetric(horizontal: 30),

      child: Text(
        text,

        style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget optionButton(String text, String selected, String type) {
    return ElevatedButton(
      onPressed: () {
        setState(() {
          if (type == "risk") {
            risk = text;
          }

          if (type == "goal") {
            goal = text;
          }

          if (type == "duration") {
            duration = text;
          }

          if (type == "industry") {
            industry = text;
          }
        });
      },

      style: ElevatedButton.styleFrom(
        backgroundColor: selected == text
            ? Color(0xFF19A463)
            : Colors.grey.shade200,

        foregroundColor: selected == text ? Colors.white : Colors.black,
      ),

      child: Text(text),
    );
  }
}
