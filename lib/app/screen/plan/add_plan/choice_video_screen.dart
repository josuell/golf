import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/step_plan_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/add_plan/sub_theme_plan_screen.dart';
import 'package:inside_golf_mobile/app/screen/plan/add_plan/video_category_plan_screen.dart';
import 'package:inside_golf_mobile/app/screen/plan/add_plan/step_plan_screen.dart';
import 'package:inside_golf_mobile/app/screen/plan/add_plan/step_plan_videos_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:provider/provider.dart';

class ChoiceVideoScreen extends StatefulWidget {
  final String videoCategoriesUuid;
  final void Function(UnderSubThemeModel video) onCallback;

  const ChoiceVideoScreen({
    super.key,
    required this.videoCategoriesUuid,
    required this.onCallback,
  });

  @override
  State<ChoiceVideoScreen> createState() => _ChoiceVideoScreenState();
}

class _ChoiceVideoScreenState extends State<ChoiceVideoScreen> {
  bool isSubTheme = false;
  int pageIndex = 1;

  String subThemeUuid = "";
  String subThemeCategory = "";

  String underSubThemeUuid = "";
  String underSubThemeCategory = "";

  List<UnderSubThemeModel> videoData = [];

  @override
  Widget build(BuildContext context) {
    return Consumer<PlanProvider>(
      builder: (context, addPlan, _) {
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
        return VideoCategoryPlanScreen(
          importUuid: widget.videoCategoriesUuid,
          onTap: (stepUuid, stepCategory) async {
            setState(() {
              subThemeUuid = stepUuid;
              subThemeCategory = stepCategory;
              pageIndex++;
            });
          },
        );
      case 2:
        return SubThemePlanScreen(
          stepUuid: subThemeUuid,
          stepCategory: subThemeCategory,
          onTap: (stepUuid, stepCategory) {
            setState(() {
              underSubThemeUuid = stepUuid;
              underSubThemeCategory = stepCategory;
              pageIndex++;
            });
          },
        );
      case 3:
        return StepPlanScreen(
          stepuuid: underSubThemeUuid,
          stepCategory: underSubThemeCategory,
          onTap: (videoData) {
            setState(() {
              this.videoData.clear();
              this.videoData.addAll(videoData);
              pageIndex++;
            });
          },
        );
      case 4:
        return StepPlanVideos(
          videoData: videoData,
          onTap: (video) {
            Provider.of<PlanProvider>(context, listen: false)
                .setVideoOnCreateTraining(video: video);
            Navigator.of(context).pop();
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
