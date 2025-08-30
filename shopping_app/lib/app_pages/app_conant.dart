import 'package:flutter/material.dart';
import 'package:shopping_app/app_pages/about_us.dart';
import 'package:shopping_app/app_pages/contact_us.dart';
import 'package:shopping_app/app_pages/help.dart';
import 'package:shopping_app/app_pages/home.dart';
import 'package:shopping_app/app_pages/my_cart.dart';
import 'package:shopping_app/app_pages/my_prev_orders.dart';
import 'package:shopping_app/app_pages/profile.dart';
import 'package:shopping_app/app_pages/settings.dart';
import 'package:shopping_app/first_page.dart';

class AppContant extends StatefulWidget {
  final String username;
  const AppContant({super.key, required this.username});

  @override
  State<AppContant> createState() => _AppContantState();
}

class _AppContantState extends State<AppContant> {
  int selectedindx = 0;
  late List<Widget> pages;
  @override
  void initState() {
    super.initState();
    pages = [Home(), Profile(username: widget.username), Settings()];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 253, 207, 223),
      drawer: Container(
        width: MediaQuery.of(context).size.width * 0.8,
        color: const Color.fromRGBO(241, 186, 214, 1),
        child: ListView(
          children: [
            SizedBox(height: 200),
            ListTile(
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  selectedindx = 1;
                });
              },
              leading: Icon(Icons.circle),
              title: Text(
                "Profile",
                style: TextStyle(color: const Color.fromRGBO(123, 72, 133, 1)),
              ),
              trailing: Icon(Icons.person_2_rounded),
            ),
            ListTile(
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MyCart()),
                );
              },
              leading: Icon(Icons.circle),
              title: Text(
                "My Cart",
                style: TextStyle(color: const Color.fromRGBO(123, 72, 133, 1)),
              ),
              trailing: Icon(Icons.shopping_basket),
            ),
            ListTile(
              leading: Icon(Icons.circle),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MyPrevOrders()),
                );
              },
              title: Text(
                "My Prev Orders",
                style: TextStyle(color: const Color.fromRGBO(123, 72, 133, 1)),
              ),
              trailing: Icon(Icons.replay_circle_filled_outlined),
            ),
            ListTile(
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Help()),
                );
              },
              leading: Icon(Icons.circle),
              title: Text(
                "Help",
                style: TextStyle(color: const Color.fromRGBO(123, 72, 133, 1)),
              ),
              trailing: Icon(Icons.help),
            ),
            ListTile(
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AboutUs()),
                );
              },
              leading: Icon(Icons.circle),
              title: Text(
                "About Us",
                style: TextStyle(color: const Color.fromRGBO(123, 72, 133, 1)),
              ),
              trailing: Icon(Icons.info),
            ),
            ListTile(
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ContactUs()),
                );
              },
              leading: Icon(Icons.circle),
              title: Text(
                "Contact Us",
                style: TextStyle(color: const Color.fromRGBO(123, 72, 133, 1)),
              ),
              subtitle: Text(
                "Conact Info",
                style: TextStyle(color: const Color.fromRGBO(123, 72, 133, 1)),
              ),
              trailing: Icon(Icons.contact_mail),
            ),
            ListTile(
              onTap: () {
                Navigator.of(context).pop();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => FirstPage()),
                  (Route<dynamic> route) => false,
                );
              },
              leading: Icon(Icons.circle),
              title: Text(
                "Log out",
                style: TextStyle(color: const Color.fromRGBO(123, 72, 133, 1)),
              ),
              trailing: Icon(Icons.logout),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 240, 145, 176),
        centerTitle: true,
        title: Text(
          "StyleHub",
          style: TextStyle(color: const Color.fromARGB(255, 253, 218, 250)),
        ),
      ),
      body: pages[selectedindx],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedindx,
        onTap: onitemtap,
        items: [
          BottomNavigationBarItem(label: "Home", icon: Icon(Icons.home)),
          BottomNavigationBarItem(label: "Profile", icon: Icon(Icons.person)),
          BottomNavigationBarItem(label: "Setings", icon: Icon(Icons.settings)),
        ],
      ),
    );
  }

  onitemtap(int index) {
    selectedindx = index;
    setState(() {});
  }
}
