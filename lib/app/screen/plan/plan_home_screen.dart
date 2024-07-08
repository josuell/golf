import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/screen/plan/add_plan/add_plan.dart';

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
        child: AddPlan(),
      )
    );
  }
}
