//import 'package:easy_localization/easy_localization.dart';
import 'package:easy_localization/easy_localization.dart';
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
      drawer: Container(
        color: Theme.of(context).drawerTheme.backgroundColor,
        width: MediaQuery.of(context).size.width * 0.8,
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
                tr("profile"),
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
                tr("cart"),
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
                tr("prev"),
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
                tr("help"),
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
                tr("about"),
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
                tr("contact"),
                style: TextStyle(color: const Color.fromRGBO(123, 72, 133, 1)),
              ),
              subtitle: Text(
                tr("contac info"),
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
                tr("log out"),
                style: TextStyle(color: const Color.fromRGBO(123, 72, 133, 1)),
              ),
              trailing: Icon(Icons.logout),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          tr("stylehub"),
          style: TextStyle(color: const Color.fromARGB(255, 253, 218, 250)),
        ),
      ),
      body: pages[selectedindx],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedindx,
        onTap: onitemtap,
        items: [
          BottomNavigationBarItem(label: tr("home"), icon: Icon(Icons.home)),
          BottomNavigationBarItem(
            label: tr("profile"),
            icon: Icon(Icons.person),
          ),
          BottomNavigationBarItem(
            label: tr("settings"),
            icon: Icon(Icons.settings),
          ),
        ],
      ),
    );
  }

  onitemtap(int index) {
    selectedindx = index;
    setState(() {});
  }
}
