import 'package:flutter/material.dart';
import 'package:responsi_mobile/screens/home_screen.dart';
import 'package:responsi_mobile/screens/login_screen.dart';

void main() async {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "My App",
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: LoginPage(),
      routes: {
        '/home': (context) => const HomePage(),
      },
    );
  }
}