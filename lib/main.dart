import 'package:flutter/material.dart';
import 'package:flutter_task2_barrios/pavlova.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TASK 1 - Barrios',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Color(0xFFF8F6FA),
      ),
      home: Pavlova(),
    );
  }
}
