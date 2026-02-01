import 'package:flutter/material.dart';
import 'home.dart';
import 'assignment2/assignment.dart';

class MyAPP extends StatelessWidget {
  const MyAPP({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'My First App', home: Assignment2());
  }
}
