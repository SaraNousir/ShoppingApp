import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shopping_app/app_pages/privacy_policy.dart';
import 'package:shopping_app/app_pages/theme_controller.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  bool isDark = ThemeController.themeNotifier.value == ThemeMode.dark;
  bool notifications = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(
                Icons.settings_applications_sharp,
                color: const Color.fromARGB(255, 196, 143, 190),
                size: 170,
              ),
            ),
          ),

          SwitchListTile(
            secondary: const Icon(Icons.dark_mode, color: Colors.pink),
            title: Text(tr("dark mode")),
            value: isDark,
            onChanged: (bool value) {
              setState(() {
                isDark = value;
              });
              ThemeController.themeNotifier.value = value
                  ? ThemeMode.dark
                  : ThemeMode.light;
            },
          ),

          SwitchListTile(
            title: Text(tr("enable notifications")),
            subtitle: Text(tr("notifi")),
            value: notifications,
            onChanged: (bool value) {
              setState(() {
                notifications = value;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(value ? tr("on notif") : tr("off notif")),
                ),
              );
            },
            secondary: Icon(Icons.notifications),
          ),

          ListTile(
            leading: Icon(Icons.language_rounded, color: Colors.pink),
            title: Text(tr("lang")),
            onTap: () {
              if (context.locale == Locale('en')) {
                context.setLocale(Locale('ar'));
              } else {
                context.setLocale(Locale('en'));
              }
            },
          ),

          ListTile(
            leading: Hero(
              tag: "PrivacyIcon",
              child: Icon(
                Icons.privacy_tip_outlined,
                color: const Color.fromARGB(255, 196, 143, 190),
              ),
            ),
            title: Text(tr("pp")),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => PrivacyPolicy()),
              );
            },
          ),
        ],
      ),
    );
  }
}
