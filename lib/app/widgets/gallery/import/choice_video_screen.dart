import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/models/plan/add/menu_import_list_model.dart';
import 'package:inside_golf_mobile/app/models/plan/add/step_plan_model.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/import/sub_theme_plan_screen.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/import/video_category_plan_screen.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/import/step_plan_screen.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/import/step_plan_videos_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class ChoiceVideoScreen extends StatefulWidget {
  final MenuImportListModel menuModel;
  final void Function(UnderSubThemeModel video) onCallback;

  const ChoiceVideoScreen({
    super.key,
    required this.menuModel,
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
  late MenuImportListModel menuImportListModel;

  @override
  void initState() {
    super.initState();
    menuImportListModel = widget.menuModel;
    if (menuImportListModel.isFavorite!) {
      pageIndex = 4;
      underSubThemeUuid = menuImportListModel.uuid;
      underSubThemeCategory = menuImportListModel.category!;
      hasUnderSubTheme = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            CustomAppBar(
              title: word.chooseVideo,
              autoPop: false,
              onPressed: () {
                if (pageIndex > 1) {
                  if (pageIndex == 4 && menuImportListModel.isFavorite!) {
                    Navigator.of(context).pop();
                  } else {
                    setState(() {
                      if (!hasSubTheme) {
                        pageIndex--;
                      }
                      if (!hasUnderSubTheme) {
                        pageIndex--;
                      }
                      pageIndex--;
                    });
                  }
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
          importUuid: widget.menuModel.uuid,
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
            print(pageIndex);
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
