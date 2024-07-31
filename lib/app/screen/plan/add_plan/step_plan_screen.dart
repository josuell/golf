import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/step_plan_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/add_plan/step_plan_videos.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/import_layout.dart';
import 'package:inside_golf_mobile/app/widgets/list_tile/step_list_tile.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:provider/provider.dart';

class StepPlanScreen extends StatefulWidget {
  final String stepuuid;
  final String stepCategory;
  final void Function(UnderSubThemeModel video) onCallback;

  const StepPlanScreen({
    super.key,
    required this.stepuuid,
    required this.stepCategory,
    required this.onCallback,
  });

  @override
  State<StepPlanScreen> createState() => _StepPlanScreenState();
}

class _StepPlanScreenState extends State<StepPlanScreen> {
  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      getStepPlanList();
    });
  }

  getStepPlanList() async {
    var provider = Provider.of<PlanProvider>(context, listen: false);
    await provider.getListStepPlan(widget.stepuuid, widget.stepCategory);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PlanProvider>(
      builder: (context, addPlan, child) {
        return LoaderWrapper(
          isLoading: addPlan.isLoading,
          child: ImportLayout(
              content: ListView.builder(
            itemCount: addPlan.stepPlanList.length,
            itemBuilder: (context, index) {
              final stepPlan = addPlan.stepPlanList[index];
              return StepListTile(
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => StepPlanVideos(
                      videoData: stepPlan.underSubTheme,
                      onCallback: widget.onCallback,
                    ),
                  ));
                },
                imageUrl: stepPlan.thumbnail,
                title: stepPlan.title,
                checkList: stepPlan.informations,
                checkAll: true,
                showFavorite: false,
                duration: stepPlan.totalVideoDuration,
                isEnabled: true,
              );
            },
          )),
        );
      },
    );
  }
}
