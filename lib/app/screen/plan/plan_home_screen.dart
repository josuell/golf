import 'package:flutter/material.dart';

class PlanHomeScreen extends StatefulWidget {
  const PlanHomeScreen({super.key});

  @override
  State<PlanHomeScreen> createState() => _PlanHomeScreenState();
}

class _PlanHomeScreenState extends State<PlanHomeScreen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text("Plan screen"),
      ),
    );
  }
}
