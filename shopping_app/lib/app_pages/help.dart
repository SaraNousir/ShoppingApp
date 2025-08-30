import 'package:flutter/material.dart';

class Help extends StatefulWidget {
  const Help({super.key});

  @override
  State<Help> createState() => _HelpState();
}

class _HelpState extends State<Help> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 253, 207, 223),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 240, 145, 176),
        centerTitle: true,
        title: Text(
          "StyleHub",
          style: TextStyle(color: const Color.fromARGB(255, 253, 218, 250)),
        ),
      ),
      body: ListView(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(
                Icons.help_outline_outlined,
                color: const Color.fromARGB(255, 196, 143, 190),
                size: 170,
              ),
            ),
          ),

          SizedBox(height: 9),
          Center(
            child: Text(
              "Help & FAQ",
              style: TextStyle(
                fontSize: 30,
                color: const Color.fromRGBO(123, 72, 133, 1),
              ),
            ),
          ),

          ExpansionTile(
            title: Text("How to buy?"),
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Browse products, add them to your cart, and then proceed to checkout.",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),

          ExpansionTile(
            title: Text("How to return?"),
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "You can request a return within 7 days of delivery. Go to 'My Prev Orders' and select 'Return'.",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),

          ExpansionTile(
            title: Text("How to contact support?"),
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "You can reach us via the 'Contact Us' page or by emilling StyleHub@gmail.com.",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
