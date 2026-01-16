import 'package:flutter/material.dart';
// import 'package:technical_app/screans/home.dart';
import 'package:technical_app/screans/login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SafeArea(
        child: Scaffold(
          backgroundColor: Color.fromARGB(255, 135, 193, 241),
          appBar: null,
          body:  LoginScreen(),
        ),
      ),
    );
  }
}