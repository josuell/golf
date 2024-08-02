import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/step_plan_model.dart';
import 'package:inside_golf_mobile/app/widgets/list_tile/step_list_tile.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/search_bar/custom_search_bar.dart';
import 'package:provider/provider.dart';

class StepPlanScreen extends StatefulWidget {
  final String stepuuid;
  final String stepCategory;
  final void Function(List<UnderSubThemeModel> videoData) onTap;

  const StepPlanScreen({
    super.key,
    required this.stepuuid,
    required this.stepCategory,
    required this.onTap,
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
        return Scaffold(
          body: SafeArea(
            child: LoaderWrapper(
              isLoading: addPlan.isLoading,
              child: Column(
                children: [
                  const CustomSearchBar(),
                  const SizedBox(
                    height: 16,
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: ListView.builder(
                        itemCount: addPlan.stepPlanList.length,
                        itemBuilder: (context, index) {
                          final stepPlan = addPlan.stepPlanList[index];
                          return StepListTile(
                            onTap: () {
                              widget.onTap(stepPlan.underSubTheme);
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
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
