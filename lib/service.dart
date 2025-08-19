import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart'as http;

Future<void> student({
  required BuildContext context,
  required String Name,
  required String email,
  required String register_number,
  required String department,
}) async {
  try {
    await FirebaseFirestore.instance.collection("datas").add({
      "Name": Name,
      "Register Number": register_number,
      "Email": email,
      "Department": department,
    });
    Navigator.pop(context);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("student data added")));
  } catch (e) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(e.toString())));
  }
}

Stream<QuerySnapshot> fetch_data() {
  return FirebaseFirestore.instance.collection("datas").snapshots();
}

Future<void> deletestudent(String id, BuildContext context) async {
  try {
    await FirebaseFirestore.instance.collection("datas").doc(id).delete();
  } catch (e) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Student data deleted")));
  }
}

Future<void> updatestudent(
  String id,
  String Name,
  String register_number,
  String email,
  String department,
  BuildContext context,
) async {
  try {
    await FirebaseFirestore.instance.collection("datas").doc(id).update({
      "Name": Name,
      "Register Number": register_number,
      "Email": email,
      "Department": department,
    });
    Navigator.pop(context);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Student data updated")));
  }
   catch (e) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(e.toString())));
  }
}
Future<String> chatbot(String Usertext) async {
  final Response = await http.post(
    Uri.parse(
      "https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=AIzaSyArF7Dqq5a92P7xURVCz7RJ6zF81GMEhuw",
    ), headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "contents": [
          {
            "parts": [
              {"text": Usertext}
            ]
          }
        ]
      }));
  if (Response.statusCode == 200) {
    final json = jsonDecode(Response.body);
    return json['candidates'][0]["content"]["parts"][0]["text"];
  } else {
    return "something went wrong ";
  }
}
  


