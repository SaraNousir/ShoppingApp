import 'package:flutter/material.dart';
import 'package:shopping_app/app_pages/home.dart';

class MyPrevOrders extends StatefulWidget {
  const MyPrevOrders({super.key});

  @override
  State<MyPrevOrders> createState() => _MyPrevOrdersState();
}

class _MyPrevOrdersState extends State<MyPrevOrders> {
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
                Icons.replay_circle_filled_outlined,
                color: const Color.fromARGB(255, 196, 143, 190),
                size: 170,
              ),
            ),
          ),

          SizedBox(height: 9),
          Center(
            child: Text(
              "Previous Orders",
              style: TextStyle(
                fontSize: 30,
                color: const Color.fromRGBO(123, 72, 133, 1),
              ),
            ),
          ),

          SizedBox(height: 10),
          Center(
            child: Text(
              "You haven't ordered anything yet!",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
          ),

          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(
                context,
                MaterialPageRoute(builder: (context) => Home()),
              );
            },
            child: Text("Star Shopping"),
          ),
        ],
      ),
    );
  }
}
