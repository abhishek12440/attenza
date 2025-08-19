
import 'package:attenza/screen.dart';
import 'package:attenza/users.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  TextEditingController usernamecontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  final String adminname = "admin";

  final String adminpass = "123456";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [const Color.fromARGB(255, 156, 148, 148), Colors.white],
          ),
        ),
        child: Align(
          alignment: Alignment.topCenter,
          child: Column(
            children: [
              SizedBox(height: 50),
              Text(
                "Attenza",
                style: GoogleFonts.peralta(
                  fontWeight: FontWeight.bold,
                  fontSize: 60,
                ),
              ),
              SizedBox(height: 100),
              SizedBox(
                height: 320,
                width: 400,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    child: Column(
                      children: [
                        SizedBox(height: 12),
                        Text(
                          "Admin Login",
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 27),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextField(
                            controller: usernamecontroller,
                            decoration: InputDecoration(
                              label: Text("Username"),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                              suffixIcon: Icon(Icons.person_pin_outlined),
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextField(
                            controller: passwordcontroller,
                            decoration: InputDecoration(
                              label: Text("password"),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                              suffixIcon: Icon(Icons.password),
                            ),
                          ),
                        ),
                        SizedBox(height: 30),
                        ElevatedButton(
                          onPressed: () { if(usernamecontroller.text== adminname&& passwordcontroller.text==adminpass){
                            Navigator.push(context, MaterialPageRoute(builder: (context) => Screen (),));
                          }},
                          child: Text("Login"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(
                              255,
                              42,
                              32,
                              32,
                            ),
                            foregroundColor: Colors.white,
                            minimumSize: Size(150, 50),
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
      ),
    );
  }
}
