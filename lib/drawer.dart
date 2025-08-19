import 'package:flutter/material.dart';

class mainfunction extends StatelessWidget {
  const mainfunction({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("drawer")),
      drawer: Drawer(backgroundColor: Colors.transparent,
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage("assets/screen.jpg") ,
                fit:BoxFit.fill),
              ),
              currentAccountPicture: CircleAvatar(
              ),
              accountName: Text("abin"),
              accountEmail: Text("abinnjr@gmail.com"),
            ),
            ListTile(
              title: Text(
                "alert",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(title: Text("google")),
          ],
        ),
      ),
    );
  }
}
