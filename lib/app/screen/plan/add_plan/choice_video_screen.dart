import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/step_plan_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/add_plan/program_plan_screen.dart';
import 'package:inside_golf_mobile/app/screen/plan/add_plan/step_plan_screen.dart';
import 'package:inside_golf_mobile/app/screen/plan/add_plan/step_plan_videos_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:provider/provider.dart';

class ChoiceVideoScreen extends StatefulWidget {
  final String videoCategoriesUuid;
  final Future<void> Function(String uuid) getData;
  final bool? isSubTheme;
  final void Function(UnderSubThemeModel video) onCallback;

  const ChoiceVideoScreen({
    super.key,
    required this.videoCategoriesUuid,
    required this.getData,
    this.isSubTheme = false,
    required this.onCallback,
  });

  @override
  State<ChoiceVideoScreen> createState() => _ChoiceVideoScreenState();
}

class _ChoiceVideoScreenState extends State<ChoiceVideoScreen> {
  bool isSubTheme = false;
  int pageIndex = 1;

  String stepUuid = "";
  String stepCategory = "";
  List<UnderSubThemeModel> videoData = [];

  @override
  void initState() {
    super.initState();

    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      isSubTheme = widget.isSubTheme!;
      widget.getData(widget.videoCategoriesUuid);
    });
  }

  getListSubThemeVideoCategory(String uuid, String category) async {
    var provider = Provider.of<PlanProvider>(context, listen: false);
    await provider.getListSubThemeVideoCategory(uuid, category);
    setState(() => isSubTheme = true);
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
                  CustomAppBar(
                    title: "Choisissez une vidéo",
                    autoPop: false,
                    onPressed: () {
                      if (pageIndex > 1) {
                        setState(() {
                          pageIndex--;
                        });
                      }
                    },
                  ),
                  Expanded(
                    child: _currentPage(),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _currentPage() {
    switch (pageIndex) {
      case 1:
        return ProgramPlanScreen(
          videoCategoriesUuid: widget.videoCategoriesUuid,
          getData: widget.getData,
          onTap: (stepUuid, stepCategory) {
            setState(() {
              this.stepUuid = stepUuid;
              this.stepCategory = stepCategory;
              pageIndex++;
            });
          },
        );
      case 2:
        return StepPlanScreen(
          stepuuid: stepUuid,
          stepCategory: stepCategory,
          onTap: (videoData) {
            setState(() {
              this.videoData.clear();
              videoData.addAll(videoData);
              pageIndex++;
            });
          },
        );
      case 3:
        return StepPlanVideos(
          videoData: videoData,
          onTap: (video) {
            widget.onCallback(video);
          },
        );

      default:
        return const SizedBox(
          child: Center(
            child: Text(
              "Error index",
            ),
          ),
        );
    }
  }
}
