import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/plan/service/plan_service.dart';
import 'package:inside_golf_mobile/app/models/plan/add/step_plan_model.dart';
import 'package:inside_golf_mobile/app/widgets/list_tile/step_list_tile.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class StepPlanScreen extends StatefulWidget {
  final String stepuuid;
  final String stepCategory;
  final TrainingType trainingType;
  final void Function(List<UnderSubThemeModel> videoData) onTap;

  const StepPlanScreen({
    super.key,
    required this.stepuuid,
    required this.stepCategory,
    required this.onTap,
    required this.trainingType,
  });

  @override
  State<StepPlanScreen> createState() => _StepPlanScreenState();
}

class _StepPlanScreenState extends State<StepPlanScreen> {
  final PlanService _planService = PlanService();
  List<StepPlanModel> stepPlanList = [];
  List<StepPlanModel> stepPlanSearchList = [];
  bool isLoading = false;
  TextEditingController searchController = TextEditingController();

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
    if (mounted) {
      setState(() {
        stepPlanList = list;
        stepPlanSearchList = list;
      });
    }
  }

  void search(String text) {
    setState(() {
      stepPlanSearchList = stepPlanList
          .where(
            (element) =>
                element.title.toLowerCase().contains(text.toLowerCase()),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return LoaderWrapper(
      isLoading: isLoading,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            const SizedBox(
              height: 16,
            ),
            CustomTextField(
              controller: searchController,
              hintText: word.programsHint,
              onChange: (value) {
                search(searchController.text);
              },
              validator: (validator) => null,
              prefixIcon: Container(
                margin: const EdgeInsets.only(left: 16, right: 5),
                child: SvgPicture.asset(
                  AppIconAssets.searchIcon,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: stepPlanSearchList.length,
                itemBuilder: (context, index) {
                  final stepPlan = stepPlanSearchList[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: StepListTile(
                      onTap: () {
                        widget.onTap(stepPlan.underSubTheme);
                        print("stepplan: ${stepPlan.uuid}");
                      },
                      imageUrl: stepPlan.thumbnail,
                      videoUuid: "",
                      title: stepPlan.title,
                      checkList: stepPlan.informations,
                      checkAll: true,
                      showFavorite: false,
                      duration: stepPlan.totalVideoDuration,
                      isEnabled: true,
                      trainingType: widget.trainingType,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
