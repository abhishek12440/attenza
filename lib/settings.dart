import 'package:attenza/loginpage.dart';
import 'package:attenza/screen.dart';
import 'package:attenza/users.dart';
import 'package:flutter/material.dart';

class AdminSettingsPage extends StatelessWidget {
  const AdminSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: const Color.fromARGB(255, 133, 133, 134),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 20),

          // Profile Settings
          ListTile(
            leading: const Icon(Icons.security_update_warning),
            title: const Text("About"),
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Padding(
                    padding: const EdgeInsets.only(left: 30),
                    child: const Text(
                      "Software information",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text("version : 23.4.29.2025"),
                      Padding(
                        padding: const EdgeInsets.only(right: 80),
                        child: Text("google upadate : july 2025"),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 9),
                        child: Text("Build Number : PD2066F_EX_8.70"),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 22),
                        child: Text("Licensed : Google LLC"),
                      ),
                    ],
                  ),actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Close"),
                    ),],
                ),
              );
            },
          ),

          // Manage Students
          ListTile(
            leading: const Icon(Icons.group),
            title: const Text("Manage Students"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Users()),
              );
            },
          ),

          // Logout
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text("Logout"),
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Confirm Logout"),
                  content: const Text("Are you sure you want to log out?"),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Cancel"),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Loginpage(),
                          ),
                        );
                      },
                      child: const Text("Logout"),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
