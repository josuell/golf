import 'package:flutter/material.dart';

class TestingHomeScreen extends StatefulWidget {
  const TestingHomeScreen({super.key});

  @override
  State<TestingHomeScreen> createState() => _TestingHomeScreenState();
}

class _TestingHomeScreenState extends State<TestingHomeScreen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text("Testing screen"),
      ),
    );
  }
}
