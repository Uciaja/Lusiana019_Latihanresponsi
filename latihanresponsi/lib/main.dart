import 'package:flutter/material.dart';
import 'package:latihanresponsi/screens/home_screens.dart';

void main() {
  runApp(const AmiiboApp());
}

class AmiiboApp extends StatelessWidget {
  const AmiiboApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Amiibo App",
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}
