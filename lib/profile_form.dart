import 'package:flutter/material.dart';
import 'profile_details.dart';

class ProfileForm extends StatefulWidget {
  @override
  State<ProfileForm> createState() {
    return ProfileFormState();
  }
}

class ProfileFormState extends State<ProfileForm> {
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  String gender = "";

  bool maths = false;
  bool physics = false;
  bool chemistry = false;

  @override
  Widget build(BuildContext context) {
    bool completed = false;

    if (firstNameController.text != "" &&
        lastNameController.text != "" &&
        emailController.text != "" &&
        phoneController.text != "" &&
        gender != "" &&
        (maths == true || physics == true || chemistry == true)) {
      completed = true;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 45,
                child: Text(
                  "P",
                  style: TextStyle(
                    fontSize: 40,
                  ),
                ),
              ),
            ),

            SizedBox(height: 25),

            Text(
              "First Name",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 5),

            TextField(
              controller: firstNameController,
              onChanged: (value) {
                setState(() {});
              },
              decoration: InputDecoration(
                hintText: "Enter first name",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            Text(
              "Last Name",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 5),

            TextField(
              controller: lastNameController,
              onChanged: (value) {
                setState(() {});
              },
              decoration: InputDecoration(
                hintText: "Enter last name",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            Text(
              "Email",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 5),

            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              onChanged: (value) {
                setState(() {});
              },
              decoration: InputDecoration(
                hintText: "Enter email",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            Text(
              "Phone Number",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 5),

            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              onChanged: (value) {
                setState(() {});
              },
              decoration: InputDecoration(
                hintText: "Enter phone number",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            Text(
              "Gender",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            Row(
              children: [
                Radio(
                  value: "Male",
                  groupValue: gender,
                  onChanged: (value) {
                    setState(() {
                      gender = value.toString();
                    });
                  },
                ),

                InkWell(
                    onTap: (){
                      setState(() {
                        gender = "Male";
                      });
                    },
                    child: Text("Male")),

                SizedBox(width: 20),

                Radio(
                  value: "Female",
                  groupValue: gender,
                  onChanged: (value) {
                    setState(() {
                      gender = value.toString();
                    });
                  },
                ),

                InkWell(
                    onTap: (){
                      setState(() {
                        gender = "Female";
                      });
                    },
                    child: Text("Female")),
              ],
            ),

            SizedBox(height: 20),

            Text(
              "Subjects",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text("Select at least one subject"),

            SizedBox(height: 10),

            Row(
              children: [
                Checkbox(
                  value: maths,
                  onChanged: (value) {
                    setState(() {
                      maths = value!;
                    });
                  },
                ),

                InkWell(
                    onTap: (){
                      setState(() {
                        maths = !maths;
                      });
                    },
                    child: Text("Maths")),
              ],
            ),

            Row(
              children: [
                Checkbox(
                  value: physics,
                  onChanged: (value) {
                    setState(() {
                      physics = value!;
                    });
                  },
                ),

                InkWell(
                    onTap: (){
                      setState(() {
                        physics = !physics;
                      });
                    },
                    child: Text("Physics")),
              ],
            ),

            Row(
              children: [
                Checkbox(
                  value: chemistry,
                  onChanged: (value) {
                    setState(() {
                      chemistry = value!;
                    });
                  },
                ),

                InkWell(
                    onTap: (){
                      setState(() {
                        chemistry = !chemistry;
                      });
                    },
                    child: Text("Chemistry")),
              ],
            ),

            SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton(
                onPressed: completed == true
                    ? () {
                  String subjects = "";

                  if (maths == true) {
                    subjects = "Maths";
                  }

                  if (physics == true) {
                    if (subjects != "") {
                      subjects = "$subjects, Physics";
                    } else {
                      subjects = "Physics";
                    }
                  }

                  if (chemistry == true) {
                    if (subjects != "") {
                      subjects = "$subjects, Chemistry";
                    } else {
                      subjects = "Chemistry";
                    }
                  }

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return ProfileDetails(
                          firstName: firstNameController.text,
                          lastName: lastNameController.text,
                          email: emailController.text,
                          phone: phoneController.text,
                          gender: gender,
                          subjects: subjects,
                        );
                      },
                    ),
                  );
                }
                    : null,

                child: Text(
                  "Submit",
                  style: TextStyle(
                    fontSize: 18,
                  ),
                ),
              ),
            ),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}