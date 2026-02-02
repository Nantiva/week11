import 'package:flutter/material.dart';
import 'package:persist_sqlite/screens/student_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: StudentScreen());
  }
}