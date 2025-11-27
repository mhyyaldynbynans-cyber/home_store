import 'package:flutter/material.dart';
import 'package:home_store/screens/home_screen.dart';


void main() {
  runApp(const HomeEaseApp());
}

class HomeEaseApp extends StatelessWidget {
  const HomeEaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Home Store',
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}
