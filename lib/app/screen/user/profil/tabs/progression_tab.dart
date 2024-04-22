import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/widgets/score_goal.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/widgets/score.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/app/widget/button/share_friends_button.dart';
import 'package:inside_golf_mobile/app/widget/divider/default_divider.dart';
import 'package:inside_golf_mobile/app/widget/gallery/video/video_thumbnail.dart';
import 'package:percent_indicator/percent_indicator.dart';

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
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              defaultContainer(const ScoreContainer()),
              defaultContainer(const ScoringGoal()),
              currentLevelSection(),
              monthlyProgress(),
              defaultContainer(Column(
                children: [
                  Text(
                    word!.momentSwing,
                    style: theme!.titleSmall,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      const VideoThumbnail(),
                      GestureDetector(
                        child: Container(
                          width: 170,
                          height: 170,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: AppColors.blue80),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(
                                height: 66,
                                width: 66,
                                child: CircleAvatar(
                                  backgroundColor: AppColors.green60,
                                  child: Icon(
                                    Icons.add,
                                    color: AppColors.blue80,
                                    size: 29,
                                  ),
                                ),
                              ),
                              Text(
                                word!.importVideo,
                                style: theme!.labelLarge!.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              )
                            ],
                          ),
                        ),
                      )
                    ],
                  )
                ],
              )),
              Container(
                  margin: const EdgeInsets.symmetric(vertical: 25),
                  child: const ShareWithFriendsButton())
            ]),
      ),
    );
  }

  Widget defaultContainer(Widget child) {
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
    return defaultContainer(Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          word!.currentLevent,
          style: theme!.titleSmall,
        ),
        const SizedBox(
          height: 20,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              children: [
                Transform.scale(
                  scale: 0.75,
                  child: CircularPercentIndicator(
                    radius: 100,
                    lineWidth: 18,
                    backgroundColor: AppColors.grey10,
                    percent: 0.78,
                    progressColor: AppColors.blue80,
                    center: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "28",
                          style: theme!.titleLarge,
                        ),
                        Text(
                          "HCP",
                          style: theme!.titleSmall!
                              .copyWith(fontWeight: FontWeight.normal),
                        )
                      ],
                    ),
                  ),
                ),
                Text(
                  word!.practice,
                  style:
                      theme!.labelMedium!.copyWith(fontWeight: FontWeight.bold),
                )
              ],
            ),
            Column(
              children: [
                Transform.scale(
                  scale: 0.75,
                  child: CircularPercentIndicator(
                    radius: 100,
                    lineWidth: 18,
                    backgroundColor: AppColors.grey10,
                    percent: 0.78,
                    progressColor: AppColors.blue30,
                    center: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "31",
                          style: theme!.titleLarge!
                              .copyWith(color: AppColors.blue30),
                        ),
                        Text(
                          "HCP",
                          style: theme!.titleSmall!.copyWith(
                              fontWeight: FontWeight.normal,
                              color: AppColors.blue30),
                        )
                      ],
                    ),
                  ),
                ),
                Text(
                  word!.course,
                  style: theme!.labelMedium!.copyWith(
                      fontWeight: FontWeight.bold, color: AppColors.blue30),
                )
              ],
            )
          ],
        )
      ],
    ));
  }

  Widget monthlyProgress() {
    return defaultContainer(Column(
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
