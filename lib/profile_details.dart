import 'package:flutter/material.dart';

class ProfileDetails extends StatelessWidget {
  String firstName;
  String lastName;
  String email;
  String phone;
  String gender;
  String subjects;

  ProfileDetails({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.gender,
    required this.subjects,
  });

  @override
  Widget build(BuildContext context) {
    Color boxColor = Colors.lightBlue.shade100;

    if (gender == "Female") {
      boxColor = Colors.pink.shade100;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(20),
              child: Center(
                child: Container(
                  //width: double.infinity,
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: boxColor,
                    border: Border.all(
                      color: Colors.black,
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 42,
                        backgroundColor: Colors.white,
                        child: Text(
                          firstName[0].toUpperCase(),
                          style: TextStyle(
                            fontSize: 35,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),

                      SizedBox(width: 20),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "$firstName $lastName",
                              style: TextStyle(
                                fontSize: 23,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 15),

                            Text(
                              "Email: $email",
                              style: TextStyle(
                                fontSize: 16,
                              ),
                            ),

                            SizedBox(height: 10),

                            Text(
                              "Phone: $phone",
                              style: TextStyle(
                                fontSize: 16,
                              ),
                            ),

                            SizedBox(height: 10),

                            Text(
                              "Gender: $gender",
                              style: TextStyle(
                                fontSize: 16,
                              ),
                            ),

                            SizedBox(height: 10),

                            Text(
                              "Subjects: $subjects",
                              style: TextStyle(
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}