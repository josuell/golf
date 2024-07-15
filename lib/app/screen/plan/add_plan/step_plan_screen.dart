import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/import_layout.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/step_card.dart';
import 'package:provider/provider.dart';

class StepPlanScreen extends StatefulWidget {
  const StepPlanScreen({super.key});

  @override
  State<StepPlanScreen> createState() => _StepPlanScreenState();
}

class _StepPlanScreenState extends State<StepPlanScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, value, child) {
        return ImportLayout(
            content: ListView.builder(
          itemCount: 1,
          itemBuilder: (context, index) {
            return StepCard();
          },
        ));
      },
    );
  }
}
