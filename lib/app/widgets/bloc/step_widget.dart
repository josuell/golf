import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_plan_model.dart';
import 'package:inside_golf_mobile/app/screen/training/program/program_step_screen.dart';
import 'package:inside_golf_mobile/app/widgets/list_tile/step_list_tile.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class StepWidget extends StatelessWidget {
  final ProgramPlanModel plan;
  final bool isEnabled;
  const StepWidget({
    super.key,
    required this.plan,
    required this.isEnabled,
  });

  @override
  Widget build(BuildContext context) {
    final checkIfAllViewed =
        plan.stepPlanList.where((plan) => plan.video.isViewed!).length ==
            plan.stepPlanList.length;
    return StepListTile(
      imageUrl: plan.imageUrl!,
      title: plan.name,
      checkList: plan.improvements,
      checkAll: checkIfAllViewed,
      isEnabled: isEnabled,
      duration: plan.planDuration(),
      onTap: () {
        if (isEnabled) {
          pushScreenWithNavBar(
            context,
            ProgramStepScreen(
              completeProgramNstep: plan,
              isEnabled: isEnabled,
            ),
          );
        }
      },
    );
  }
}
