import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/models/plan/add/step_plan_model.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/import/sub_theme_plan_screen.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/import/video_category_plan_screen.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/import/step_plan_screen.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/import/step_plan_videos_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';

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
  bool hasSubTheme = true;
  bool hasUnderSubTheme = true;
  int pageIndex = 1;

  String subThemeUuid = "";
  String subThemeCategory = "";

  String underSubThemeUuid = "";
  String underSubThemeCategory = "";

  List<UnderSubThemeModel> videoData = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            CustomAppBar(
              title: "Choisissez une vidéo",
              autoPop: false,
              onPressed: () {
                if (pageIndex > 1) {
                  setState(() {
                    if (!hasSubTheme) {
                      pageIndex--;
                    }
                    if (!hasUnderSubTheme) {
                      pageIndex--;
                    }
                    pageIndex--;
                  });
                } else {
                  Navigator.of(context).pop();
                }
              },
            ),
            Expanded(
              child: _currentPage(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _currentPage() {
    switch (pageIndex) {
      case 1:
        return VideoCategoryPlanScreen(
          importUuid: widget.videoCategoriesUuid,
          onTap: (stepUuid, stepCategory, videoCategory) {
            setState(() {
              subThemeUuid = stepUuid;
              subThemeCategory = stepCategory;
              if (!videoCategory.hasSubTheme!) {
                hasSubTheme = false;
                pageIndex++;
              }
              if (!videoCategory.hasUnderSubTheme!) {
                hasUnderSubTheme = false;
                underSubThemeUuid = videoCategory.uuid;
                underSubThemeCategory = videoCategory.category;
                pageIndex++;
              }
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
          trainingType: TrainingType.program,
          onTap: (videoData) {
            setState(() {
              this.videoData.clear();
              this.videoData.addAll(videoData);
              pageIndex++;
            });
          },
        );
      case 4:
        return StepPlanVideosScreen(
          videoData: videoData,
          stepuuid: underSubThemeUuid,
          stepCategory: underSubThemeCategory,
          hasUnderSubTheme: hasUnderSubTheme,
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
