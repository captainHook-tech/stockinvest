import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F8FC),

      appBar: AppBar(
        backgroundColor: Color(0xFFF7F8FC),

        elevation: 0,

        leading: IconButton(
          icon: Icon(Icons.arrow_back),

          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(30),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              SizedBox(height: 20),

              Container(
                width: 60,

                height: 60,

                decoration: BoxDecoration(
                  color: Color(0xFF081F4D),

                  borderRadius: BorderRadius.circular(15),
                ),

                child: Icon(Icons.trending_up, color: Colors.green, size: 35),
              ),

              SizedBox(height: 30),

              Text(
                "Welcome Back",

                style: TextStyle(
                  fontSize: 34,

                  fontWeight: FontWeight.bold,

                  color: Color(0xFF081F4D),
                ),
              ),

              SizedBox(height: 10),

              Text(
                "Login to continue to StockInvest",

                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),

              SizedBox(height: 40),

              TextField(
                controller: emailController,

                decoration: InputDecoration(
                  hintText: "Email",

                  prefixIcon: Icon(Icons.email_outlined),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              SizedBox(height: 20),

              TextField(
                controller: passwordController,

                obscureText: true,

                decoration: InputDecoration(
                  hintText: "Password",

                  prefixIcon: Icon(Icons.lock_outline),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              SizedBox(height: 30),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: () async {
                    String email = emailController.text;

                    String password = passwordController.text;

                    if (email.isEmpty || password.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Please enter email and password"),
                        ),
                      );
                    } else {
                      SharedPreferences prefs =
                          await SharedPreferences.getInstance();

                      String savedEmail = prefs.getString("email") ?? "";

                      String savedPassword = prefs.getString("password") ?? "";

                      String savedName = prefs.getString("name") ?? "";

                      if (savedEmail.isEmpty || savedPassword.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "Account does not exist. Please register first.",
                            ),
                          ),
                        );
                      } else if (email != savedEmail ||
                          password != savedPassword) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Email or password is incorrect"),
                          ),
                        );
                      } else {
                        await prefs.setBool("loggedIn", true);

                        Navigator.pushReplacement(
                          context,

                          MaterialPageRoute(
                            builder: (context) => HomeScreen(name: savedName),
                          ),
                        );
                      }
                    }
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF081F4D),

                    foregroundColor: Colors.white,

                    padding: EdgeInsets.all(18),
                  ),

                  child: Text("LOGIN"),
                ),
              ),

              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Text("Don't have an account?"),

                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (context) => RegisterScreen(),
                        ),
                      );
                    },

                    child: Text("Register"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
