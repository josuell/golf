import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widgets/progress/custom_circular_progress.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/widgets/score_goal.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/widgets/score.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/button/import_video_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/share_friends_button.dart';
import 'package:inside_golf_mobile/app/widgets/divider/default_divider.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_thumbnail.dart';

class ProgressionTab extends StatefulWidget {
  const ProgressionTab({super.key});

  @override
  State<ProgressionTab> createState() => _ProgressionTabState();
}

class _ProgressionTabState extends State<ProgressionTab> {
  AppLocalizations? word;
  TextTheme? theme;
  @override
  Widget build(BuildContext context) {
    word = AppLocalizations.of(context)!;
    theme = Theme.of(context).textTheme;
    return SafeArea(
      child: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.only(top: 70),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  defaultContainer(child: const ScoreContainer()),
                  defaultContainer(child: const ScoringGoal()),
                  currentLevelSection(),
                  monthlyProgress(),
                  defaultContainer(
                      child: Column(
                    children: [
                      Text(
                        word!.momentSwing,
                        style: theme!.titleSmall,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            const VideoThumbnail(),
                            const SizedBox(
                              width: 20,
                            ),
                            ImportVideoButton(onImportVideo: () {})
                          ],
                        ),
                      )
                    ],
                  )),
                  Container(
                      margin: const EdgeInsets.symmetric(vertical: 25),
                      child: const ShareWithFriendsButton())
                ]),
          ),
        ),
      ),
    );
  }

  Widget defaultContainer({required Widget child}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 10,
        ),
        child,
        const SizedBox(
          height: 10,
        ),
        const DefaultDivider()
      ],
    );
  }

  Widget currentLevelSection() {
    return defaultContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            word!.currentLevel,
            style: theme!.titleSmall,
          ),
          const SizedBox(
            height: 50,
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: CustomCircularProgress(
                    labelValue: "28",
                    labelIndicator: "HCP",
                    color: ColorsPallete.blue80,
                    title: word!.practice,
                  ),
                ),
                Expanded(
                  child: CustomCircularProgress(
                    labelValue: "31",
                    labelIndicator: "HCP",
                    title: word!.course,
                    color: ColorsPallete.blue30,
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget monthlyProgress() {
    return defaultContainer(
        child: Column(
      children: [
        Text(
          word!.monthlyProgress,
          style: theme!.titleSmall,
        ),
        Text(
          word!.monthlyProgressDescription,
          style: theme!.labelLarge!.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    ));
  }
}
