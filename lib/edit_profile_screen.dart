import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController budgetController = TextEditingController();

  String risk = "";
  String goal = "";
  String duration = "";
  String industry = "";

  List<String> riskList = [
    "Low",
    "Medium",
    "High",
  ];

  List<String> goalList = [
    "Long-Term Growth",
    "Short-Term Growth",
    "Income",
    "Retirement",
  ];

  List<String> durationList = [
    "Less than 1 Year",
    "1-3 Years",
    "3-5 Years",
    "5+ Years",
  ];

  List<String> industryList = [
    "Technology",
    "Healthcare",
    "Finance",
    "Energy",
    "Consumer",
  ];

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  void loadProfile() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String savedRisk = prefs.getString("risk") ?? "";
    String savedGoal = prefs.getString("goal") ?? "";
    String savedDuration = prefs.getString("duration") ?? "";
    String savedIndustry = prefs.getString("industry") ?? "";

    setState(() {
      nameController.text = prefs.getString("name") ?? "";
      emailController.text = prefs.getString("email") ?? "";
      budgetController.text = prefs.getString("budget") ?? "";

      if (riskList.contains(savedRisk)) {
        risk = savedRisk;
      }

      if (goalList.contains(savedGoal)) {
        goal = savedGoal;
      }

      if (durationList.contains(savedDuration)) {
        duration = savedDuration;
      }

      if (industryList.contains(savedIndustry)) {
        industry = savedIndustry;
      }
    });
  }

  void saveProfile() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setString("name", nameController.text);
    await prefs.setString("email", emailController.text);
    await prefs.setString("budget", budgetController.text);
    await prefs.setString("risk", risk);
    await prefs.setString("goal", goal);
    await prefs.setString("duration", duration);
    await prefs.setString("industry", industry);

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F8FC),
      appBar: AppBar(
        title: Text(
          "Edit Profile",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Color(0xFF081F4D),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Personal Information",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF081F4D),
              ),
            ),
            SizedBox(height: 20),

            Text(
              "Name",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 7),

            TextField(
              controller: nameController,
              decoration: InputDecoration(
                hintText: "Enter your name",
                prefixIcon: Icon(Icons.person_outline),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            SizedBox(height: 20),

            Text(
              "Email",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 7),

            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                hintText: "Enter your email",
                prefixIcon: Icon(Icons.email_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            SizedBox(height: 30),

            Text(
              "Investment Preferences",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF081F4D),
              ),
            ),

            SizedBox(height: 20),

            Text(
              "Investment Budget",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 7),

            TextField(
              controller: budgetController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Example: 5000",
                prefixIcon: Icon(Icons.attach_money),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            SizedBox(height: 20),

            Text(
              "Risk Level",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 7),

            DropdownButtonFormField<String>(
              value: risk.isEmpty ? null : risk,
              hint: Text("Select Risk Level"),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: riskList.map((item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(item),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  risk = value!;
                });
              },
            ),

            SizedBox(height: 20),

            Text(
              "Investment Goal",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 7),

            DropdownButtonFormField<String>(
              value: goal.isEmpty ? null : goal,
              hint: Text("Select Investment Goal"),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: goalList.map((item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(item),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  goal = value!;
                });
              },
            ),

            SizedBox(height: 20),

            Text(
              "Investment Duration",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 7),

            DropdownButtonFormField<String>(
              value: duration.isEmpty ? null : duration,
              hint: Text("Select Investment Duration"),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: durationList.map((item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(item),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  duration = value!;
                });
              },
            ),

            SizedBox(height: 20),

            Text(
              "Preferred Industry",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 7),

            DropdownButtonFormField<String>(
              value: industry.isEmpty ? null : industry,
              hint: Text("Select Preferred Industry"),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: industryList.map((item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(item),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  industry = value!;
                });
              },
            ),

            SizedBox(height: 35),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (nameController.text.isEmpty ||
                      emailController.text.isEmpty ||
                      budgetController.text.isEmpty ||
                      risk.isEmpty ||
                      goal.isEmpty ||
                      duration.isEmpty ||
                      industry.isEmpty) {

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Please complete all fields",
                        ),
                      ),
                    );

                  } else {
                    saveProfile();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF081F4D),
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.all(18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  "SAVE CHANGES",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}