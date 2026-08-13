import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'register_screen.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Color(0xFFF6F7FB),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(30),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              SizedBox(height: 40),

              Row(
                children: [

                  Container(
                    width: 50,
                    height: 50,

                    decoration: BoxDecoration(
                      color: Color(0xFF081F4D),
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: Icon(
                      Icons.trending_up,
                      color: Color(0xFF42D392),
                      size: 30,
                    ),
                  ),

                  SizedBox(width: 12),

                  Text(
                    "StockInvest",
                    style: TextStyle(
                      color: Color(0xFF081F4D),
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                ],
              ),

              Spacer(),

              Text(
                "Welcome!",
                style: TextStyle(
                  color: Color(0xFF081F4D),
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 12),

              Text(
                "Your personalized AI-powered\ninvestment assistant.",
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 18,
                  height: 1.5,
                ),
              ),

              SizedBox(height: 50),

              // LOGIN

              SizedBox(
                width: double.infinity,
                height: 58,

                child: ElevatedButton(
                  onPressed: () {

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => LoginScreen(),
                      ),
                    );

                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF081F4D),
                    foregroundColor: Colors.white,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),

                  child: Text(
                    "LOGIN",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 15),

              // REGISTER

              SizedBox(
                width: double.infinity,
                height: 58,

                child: OutlinedButton(
                  onPressed: () {

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RegisterScreen(),
                      ),
                    );

                  },

                  style: OutlinedButton.styleFrom(
                    foregroundColor: Color(0xFF081F4D),

                    side: BorderSide(
                      color: Color(0xFF081F4D),
                      width: 2,
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),

                  child: Text(
                    "REGISTER",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),

              Center(
                child: Text(
                  "New here? Create your investor profile.",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ),

              Spacer(),

            ],
          ),
        ),
      ),
    );
  }
}
