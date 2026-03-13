import 'package:flutter/material.dart';
import 'package:loka/pages/welcomePage.dart'; 

void main() {
  runApp(const LokaApp());
}

class LokaApp extends StatelessWidget {
  const LokaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LokaGo',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color.fromARGB(255, 18, 32, 47),
      ),
      home: WelcomePage(),
    );
  }
}