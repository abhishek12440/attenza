
import 'package:attenza/loginpage.dart';

import 'package:attenza/service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Users extends StatefulWidget {
  const Users({super.key});

  @override
  State<Users> createState() => _UsersState();
}

class _UsersState extends State<Users> {
  
  @override
  TextEditingController namecount = TextEditingController();
  TextEditingController emailcount = TextEditingController();
  TextEditingController Registercount = TextEditingController();
  TextEditingController departmentcount = TextEditingController();
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("User management", style: GoogleFonts.peralta()),
        actions: [
          GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    content: Container(
                      height: 300,
                      width: 300,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 40),
                            child: CircleAvatar(
                              radius: 65,
                              child: Icon(Icons.person, size: 100),
                              backgroundColor: const Color.fromARGB(
                                255,
                                157,
                                157,
                                156,
                              ),
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Admin",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Text("admin@gmail.com"),

                          Padding(
                            padding: const EdgeInsets.only(top: 20),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                fixedSize: Size(120, 10),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(40),
                                ),
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Loginpage(),
                                  ),
                                );
                              },
                              child: Row(
                                children: [
                                  Text("sign out"),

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
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(child: Icon(Icons.person)),
            ),
          ),
        ],
        backgroundColor: Colors.black26,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          namecount.clear();
          emailcount.clear();
          Registercount.clear();
          departmentcount.clear();
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Text("Add Student Data"),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      controller: namecount,

                      decoration: InputDecoration(
                        label: Text("Name"),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                    SizedBox(height: 15),
                    TextFormField(
                      controller: emailcount,

                      decoration: InputDecoration(
                        label: Text("Email"),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                    SizedBox(height: 15),
                    TextFormField(
                      controller: Registercount,

                      decoration: InputDecoration(
                        label: Text("Register Number"),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                    SizedBox(height: 15),
                    TextFormField(
                      controller: departmentcount,

                      decoration: InputDecoration(
                        label: Text("Department"),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        student(
                          context: context,
                          Name: namecount.text,
                          email: emailcount.text,
                          register_number: Registercount.text,
                          department: departmentcount.text,
                        );
                      },
                      child: Text(
                        "Add Student",
                        style: TextStyle(color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(66, 7, 7, 7),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
        backgroundColor: const Color.fromARGB(255, 41, 41, 42),
        child: Icon(Icons.add, color: Colors.white),
      ),
      backgroundColor: const Color.fromARGB(255, 238, 239, 240),
      body: StreamBuilder(
        stream: fetch_data(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }
          final studentdata = snapshot.data!.docs;
          return ListView.builder(
            itemCount: studentdata.length,
            itemBuilder: (context, index) {
              return ListTile(
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () {
                        namecount.text = studentdata[index]["Name"];
                        emailcount.text = studentdata[index]["Email"];
                        Registercount.text =
                            studentdata[index]["Register Number"];
                        departmentcount.text = studentdata[index]["Department"];

                        showModalBottomSheet(
                          context: context,
                          builder: (context) {
                            return Column(
                              children: [
                                TextFormField(
                                  controller: namecount,

                                  decoration: InputDecoration(
                                    label: SizedBox(child: Text("Name")),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 15),
                                TextFormField(
                                  controller: emailcount,

                                  decoration: InputDecoration(
                                    label: Text(
                                      "Email",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 15),
                                TextFormField(
                                  controller: Registercount,

                                  decoration: InputDecoration(
                                    label: Text("Register Number"),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 15),
                                TextFormField(
                                  controller: departmentcount,

                                  decoration: InputDecoration(
                                    label: Text("Department"),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 20),
                                ElevatedButton(
                                  onPressed: () {
                                    updatestudent(
                                      studentdata[index].id,
                                      namecount.text,
                                      emailcount.text,
                                      Registercount.text,
                                      departmentcount.text,
                                      context,
                                    );
                                  },
                                  child: Text(
                                    "update",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color.fromARGB(
                                      66,
                                      7,
                                      7,
                                      7,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        );
                      },
                      icon: Icon(Icons.edit),
                    ),
                    IconButton(
                      onPressed: () {
                        deletestudent(studentdata[index].id, context);
                      },
                      icon: Icon(Icons.delete),
                    ),
                  ],
                ),
                title: Text(studentdata[index]['Name']),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(studentdata[index]['Email']),
                    Text(studentdata[index]['Register Number']),
                    Text(studentdata[index]['Department']),
                  ],
                ),
              );
            },
          );
        },
      ),
      
    );
  }
}
