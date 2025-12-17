import 'package:flutter/material.dart';
import 'package:pixel_snake_2p/pages/home_page.dart';
import 'package:pixel_snake_2p/pages/setting_page.dart';
import 'package:pixel_snake_2p/pages/splash_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {

    return MaterialApp(
        debugShowCheckedModeBanner: false,
      home: SplashPage(),
      routes: {
        '/splashpage':(context)=> SplashPage(),
        '/homepage':(context)=> HomePage(),
        '/settingpage':(context)=> SettingPage(),
      },
    );
  }
}
