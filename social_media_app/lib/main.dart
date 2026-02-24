import 'package:flutter/material.dart';
import 'screens/home_page.dart';

void main() {
  runApp(MySocialApp());
}

class MySocialApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: HomePage(),
    );
  }
}
