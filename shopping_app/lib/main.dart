import 'package:flutter/material.dart';
import 'package:shopping_app/app_pages/theme_controller.dart';
import 'package:shopping_app/first_page.dart';
import 'package:easy_localization/easy_localization.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ar')],
      path: 'lang',
      fallbackLocale: Locale('en'),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.themeNotifier,
      builder: (context, currentMode, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'StyleHub',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
            drawerTheme: DrawerThemeData(
              backgroundColor: const Color.fromRGBO(241, 186, 214, 1),
            ),
            appBarTheme: AppBarTheme(
              backgroundColor: const Color.fromARGB(255, 240, 145, 176),
            ),
            fontFamily: 'Sun',
            scaffoldBackgroundColor: const Color.fromARGB(255, 253, 207, 223),
          ),

          darkTheme: ThemeData(
            fontFamily: 'Sun',
            drawerTheme: DrawerThemeData(backgroundColor: Colors.black),
            scaffoldBackgroundColor: Colors.black,
            appBarTheme: AppBarTheme(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
            ),
            textTheme: TextTheme(bodyMedium: TextStyle(color: Colors.white)),
            brightness: Brightness.dark,
            colorScheme: ColorScheme.dark(primary: Colors.white),

            useMaterial3: true,
          ),
          themeMode: currentMode,

          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          home: FirstPage(),
        );
      },
    );
  }
}
