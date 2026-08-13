import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'edit_profile_screen.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  String name = "";
  String email = "";
  String budget = "";
  String risk = "";
  String goal = "";
  String duration = "";
  String industry = "";

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  void loadProfile() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    setState(() {
      name = prefs.getString("name") ?? "";
      email = prefs.getString("email") ?? "";
      budget = prefs.getString("budget") ?? "";
      risk = prefs.getString("risk") ?? "";
      goal = prefs.getString("goal") ?? "";
      duration = prefs.getString("duration") ?? "";
      industry = prefs.getString("industry") ?? "";
    });
  }

  @override
  Widget build(BuildContext context) {
    String firstLetter = "U";

    if (name.isNotEmpty) {
      firstLetter = name.substring(0, 1).toUpperCase();
    }

    return Scaffold(
      backgroundColor: Color(0xFFF7F8FC),
      appBar: AppBar(
        backgroundColor: Color(0xFF081F4D),
        foregroundColor: Colors.white,
        title: Text(
          "My Profile",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              color: Color(0xFF081F4D),
              padding: EdgeInsets.only(
                top: 20,
                bottom: 60,
              ),
              child: Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Color(0xFFE6F7ED),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        firstLetter,
                        style: TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF081F4D),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    name.isEmpty ? "User" : name,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    email.isEmpty ? "No email saved" : email,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),

            Transform.translate(
              offset: Offset(0, -30),
              child: Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 20),
                padding: EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade300,
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Investment Profile",
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF081F4D),
                      ),
                    ),
                    SizedBox(height: 15),

                    profileRow(
                      Icons.account_balance_wallet_outlined,
                      "Investment Budget",
                      budget.isEmpty ? "Not Set" : "\$$budget",
                    ),

                    Divider(),

                    profileRow(
                      Icons.speed,
                      "Risk Level",
                      risk.isEmpty ? "Not Set" : risk,
                    ),

                    Divider(),

                    profileRow(
                      Icons.trending_up,
                      "Investment Goal",
                      goal.isEmpty ? "Not Set" : goal,
                    ),

                    Divider(),

                    profileRow(
                      Icons.access_time,
                      "Investment Duration",
                      duration.isEmpty ? "Not Set" : duration,
                    ),

                    Divider(),

                    profileRow(
                      Icons.business_outlined,
                      "Preferred Industry",
                      industry.isEmpty ? "Not Set" : industry,
                    ),
                  ],
                ),
              ),
            ),

            Container(
              width: double.infinity,
              margin: EdgeInsets.symmetric(horizontal: 20),
              child: ElevatedButton(
                onPressed: () async {
                  bool? updated = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => EditProfileScreen(),
                    ),
                  );

                  if (updated == true) {
                    loadProfile();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF081F4D),
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.all(17),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: Text(
                  "EDIT PROFILE",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            SizedBox(height: 35),
          ],
        ),
      ),
    );
  }

  Widget profileRow(
      IconData icon,
      String title,
      String value,
      ) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: Color(0xFFE6F7ED),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: Color(0xFF081F4D),
            ),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Color(0xFF081F4D),
              ),
            ),
          ),
        ],
      ),
    );
  }
}