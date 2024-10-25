import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_plan_model.dart';
import 'package:inside_golf_mobile/app/screen/training/program/program_step_screen.dart';
import 'package:inside_golf_mobile/app/widgets/list_tile/step_list_tile.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class StepWidget extends StatefulWidget {
  final ProgramPlanModel plan;
  final bool isEnabled;
  final TrainingType trainingType;
  final void Function(bool isFavorite)? onFavorite;
  final Future<void> Function() onRefresh;
  const StepWidget({
    super.key,
    required this.plan,
    required this.isEnabled,
    required this.trainingType,
    this.onFavorite,
    required this.onRefresh,
  });

  @override
  State<StepWidget> createState() => _StepWidgetState();
}

class _StepWidgetState extends State<StepWidget> {
  @override
  Widget build(BuildContext context) {
    final checkIfAllViewed =
        widget.plan.stepPlanList.where((plan) => plan.video.isViewed!).length ==
            widget.plan.stepPlanList.length;

    final isFavorite = widget.plan.stepPlanList
            .where((plan) => plan.video.isFavorite!)
            .length ==
        widget.plan.stepPlanList.length;

    return StepListTile(
      imageUrl: widget.plan.imageUrl!,
      title: widget.plan.name,
      videoUuid: "",
      checkList: widget.plan.improvements,
      checkAll: checkIfAllViewed,
      isEnabled: widget.isEnabled,
      duration: widget.plan.planDuration(),
      trainingType: widget.trainingType,
      isFavorite: isFavorite,
      onChangeFavorite: () async {
        var profilProvider =
            Provider.of<ProfilProvider>(context, listen: false);
        if (isFavorite) {
          await profilProvider
              .removeFavorite(
            uuidList: widget.plan.stepPlanList
                .map((element) => element.video.uuid)
                .toList(),
          )
              .then((value) {
            if (widget.onFavorite != null) {
              widget.onFavorite!(false);
            }
          });
        } else {
          await profilProvider
              .addToFavorite(
            uuidList: widget.plan.stepPlanList
                .where((element) => !element.video.isFavorite!)
                .map((element) => element.video.uuid)
                .toList(),
            trainingType: TrainingType.program,
          )
              .then((value) {
            if (widget.onFavorite != null) {
              widget.onFavorite!(true);
            }
          });
        }
      },
      onTap: () {
        if (widget.isEnabled) {
          pushScreenWithNavBar(
            context,
            ProgramStepScreen(
              completeProgramNstep: widget.plan,
              isEnabled: widget.isEnabled,
              onRefresh: widget.onRefresh,
            ),
          );
        }
      },
    );
  }
}
