import 'package:flutter/material.dart';
import 'package:shopping_app/logindata/sign_in.dart';
import 'package:shopping_app/logindata/sign_up.dart';

class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 253, 207, 223),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 240, 145, 176),
        centerTitle: true,
        title: Text(
          "StyleHub",
          style: TextStyle(color: const Color.fromARGB(255, 255, 234, 253)),
        ),
      ),
      body: ListView(
        children: [
          SizedBox(height: 40),
          Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: const Color.fromARGB(255, 238, 145, 176),
                  blurRadius: 50,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(60),
              child: Image.asset(
                "assets/StyleHub.png",
                width: 370,
                height: 370,
                fit: BoxFit.contain,
              ),
            ),
          ),

          SizedBox(height: 10),
          Center(
            child: Text(
              "Trendy. Stylish. Affordable.",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.white70,
              ),
            ),
          ),

          SizedBox(height: 50),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SignIn()),
              );
            },
            child: Text("Sign In"),
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SignUp()),
              );
            },
            child: Text("Sign Up"),
          ),

          SizedBox(height: 20),
          Align(
            alignment: Alignment.bottomCenter,
            child: Text(
              "© 2025 StyleHub",
              style: TextStyle(fontSize: 12, color: Colors.blueGrey.shade200),
            ),
          ),
        ],
      ),
    );
  }
}
