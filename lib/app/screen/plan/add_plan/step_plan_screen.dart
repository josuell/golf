import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/plan/service/plan_service.dart';
import 'package:inside_golf_mobile/app/models/plan/step_plan_model.dart';
import 'package:inside_golf_mobile/app/widgets/list_tile/step_list_tile.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/search_bar/custom_search_bar.dart';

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
  final PlanService _planService = PlanService();
  List<StepPlanModel> stepPlanList = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        isLoading = true;
      });
      await getStepPlanList().then((onValue) {
        setState(() {
          isLoading = false;
        });
      });
    });
  }

  Future<void> getStepPlanList() async {
    final list = await _planService.getStepPlanList(
      widget.stepuuid,
      widget.stepCategory,
    );
    setState(() {
      stepPlanList = list;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LoaderWrapper(
      isLoading: isLoading,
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
                itemCount: stepPlanList.length,
                itemBuilder: (context, index) {
                  final stepPlan = stepPlanList[index];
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
    );
  }
}
