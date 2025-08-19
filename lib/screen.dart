import 'package:attenza/analysis.dart';
import 'package:attenza/calendar.dart';
import 'package:attenza/chatbot.dart';
import 'package:attenza/loginpage.dart';
import 'package:attenza/service.dart';

import 'package:attenza/settings.dart';
import 'package:attenza/users.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Screen extends StatefulWidget {
  const Screen({super.key});

  @override
  State<Screen> createState() => _ScreenState();
}

class _ScreenState extends State<Screen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Attenza", style: GoogleFonts.peralta()),
        actions: [
          GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    content: SizedBox(
                      height: 300,
                      width: 300,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 40),
                            child: CircleAvatar(
                              radius: 65,
                              child: Icon(Icons.person, size: 100),
                              backgroundColor: Color.fromARGB(
                                255,
                                157,
                                157,
                                156,
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            "Admin",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          const Text("admin@gmail.com"),
                          Padding(
                            padding: EdgeInsets.only(top: 20),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                fixedSize: Size(150, 10),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(40),
                                ),
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const Loginpage(),
                                  ),
                                );
                              },
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("Sign out"),
                                  SizedBox(width: 5),
                                  Icon(Icons.logout_outlined),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: CircleAvatar(child: Icon(Icons.person)),
            ),
          ),
        ],
        backgroundColor: const Color.fromARGB(66, 16, 15, 15),
      ),
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/college.jpg.jpg"),
            Text(
              "welcome to attenza!",
              style: GoogleFonts.loversQuarrel(
                fontWeight: FontWeight.bold,
                fontSize: 70,
              ),
            ),
          ],
        ),
      ),
      drawer: Drawer(
        backgroundColor: const Color.fromARGB(255, 144, 143, 143),
        child: ListView(
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/cat.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
              currentAccountPicture: CircleAvatar(
                child: Icon(Icons.person),
                radius: 50,
              ),
              accountName: Text(
                "admin",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              accountEmail: Text(
                "admin@gmail.com",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            ListTile(
              title: const Text(
                "User Management",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              onTap: () {
                // Example: Navigate to Users page
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Users()),
                );
              },
            ),

            ListTile(
              title: const Text(
                "Calendar",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Calendar()),
                );
              },
            ),
            ListTile(
              title: const Text(
                "Analysis",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Analysis()),
                );
              },
            ),
            ListTile(
              title: const Text(
                "Settings",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AdminSettingsPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Home()),
          );
        },
        child: CircleAvatar(
          backgroundColor: Colors.black,
          child: Image.asset("assets/chabot.png.png"),
        ),
        backgroundColor: Colors.black,
      ),
    );
  }
}
