import 'package:flutter/material.dart';
import 'set_preferences.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController nameController = TextEditingController();

  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  TextEditingController confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F8FC),

      appBar: AppBar(
        title: Text("Register"),

        backgroundColor: Color(0xFF081F4D),

        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 35),

            Container(
              width: 70,
              height: 70,

              decoration: BoxDecoration(
                color: Color(0xFF081F4D),

                borderRadius: BorderRadius.circular(15),
              ),

              child: Icon(Icons.trending_up, color: Colors.green, size: 40),
            ),

            SizedBox(height: 20),

            Text(
              "Create Your Account",

              style: TextStyle(
                fontSize: 28,

                fontWeight: FontWeight.bold,

                color: Color(0xFF081F4D),
              ),
            ),

            SizedBox(height: 8),

            Text(
              "Create your StockInvest profile",

              style: TextStyle(fontSize: 15, color: Colors.grey),
            ),

            SizedBox(height: 30),

            // NAME
            Container(
              margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),

              child: TextField(
                controller: nameController,

                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),

                  hintText: "Full Name",

                  prefixIcon: Icon(Icons.person_outline),
                ),
              ),
            ),

            // EMAIL
            Container(
              margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),

              child: TextField(
                controller: emailController,

                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),

                  hintText: "Email",

                  prefixIcon: Icon(Icons.email_outlined),
                ),
              ),
            ),

            // PASSWORD
            Container(
              margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),

              child: TextField(
                controller: passwordController,

                obscureText: true,

                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),

                  hintText: "Password",

                  prefixIcon: Icon(Icons.lock_outline),
                ),
              ),
            ),

            // CONFIRM PASSWORD
            Container(
              margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),

              child: TextField(
                controller: confirmPasswordController,

                obscureText: true,

                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),

                  hintText: "Confirm Password",

                  prefixIcon: Icon(Icons.lock_outline),
                ),
              ),
            ),

            SizedBox(height: 25),

            Container(
              width: double.infinity,

              margin: EdgeInsets.symmetric(horizontal: 30),

              child: ElevatedButton(
                onPressed: () {
                  String name = nameController.text;

                  String email = emailController.text;

                  String password = passwordController.text;

                  String confirmPassword = confirmPasswordController.text;

                  if (name.isEmpty ||
                      email.isEmpty ||
                      password.isEmpty ||
                      confirmPassword.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Please enter all details")),
                    );
                  } else if (password != confirmPassword) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Passwords do not match")),
                    );
                  } else {
                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (context) => SetPreferences(
                          name: name,

                          email: email,

                          password: password,
                        ),
                      ),
                    );
                  }
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF081F4D),

                  foregroundColor: Colors.white,

                  padding: EdgeInsets.all(17),
                ),

                child: Text("CONTINUE"),
              ),
            ),

            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
