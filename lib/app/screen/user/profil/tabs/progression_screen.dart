import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/user/provider/progression_provider.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/progress/custom_circular_progress.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/widgets/score_goal.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/widgets/score.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/button/import_video_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/share_friends_button.dart';
import 'package:inside_golf_mobile/app/widgets/divider/default_divider.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_thumbnail.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:provider/provider.dart';

import '../../../../widgets/dialog/message_dialog.dart';

class ProgressionTab extends StatefulWidget {
  const ProgressionTab({super.key});

  @override
  State<ProgressionTab> createState() => _ProgressionTabState();
}

class _ProgressionTabState extends State<ProgressionTab> {
  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await getProgressionData();
    });
  }

  Future<void> getProgressionData() async {
    ProgressionProvider progressionProvider =
        Provider.of<ProgressionProvider>(context, listen: false);
    await progressionProvider.getObjective();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme theme = Theme.of(context).textTheme;
    return Consumer<ProgressionProvider>(
        builder: (context, progressionProvider, _) {
      Future.delayed(const Duration(seconds: 3), () {
        if (progressionProvider.hasError) {
          progressionProvider.setError(false);
          DialogUtils.showMessageDialog(
            context,
            text: word.unexpectedError,
            dialogType: DialogType.error,
          );
        }
      });
      return SafeArea(
        child: LoaderWrapper(
          isLoading: progressionProvider.isLoading,
          child: RefreshIndicator(
            displacement: 100,
            edgeOffset: 10,
            onRefresh: () async {
              getProgressionData();
            },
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
                        currentLevelSection(theme, word),
                        monthlyProgress(theme, word),
                        defaultContainer(
                            child: Column(
                          children: [
                            Text(
                              word.momentSwing,
                              style: theme.titleSmall,
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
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
          ),
        ),
      );
    });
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

  Widget currentLevelSection(TextTheme theme, AppLocalizations word) {
    return defaultContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            word.currentLevel,
            style: theme.titleSmall,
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
                    title: word.practice,
                  ),
                ),
                Expanded(
                  child: CustomCircularProgress(
                    labelValue: "31",
                    labelIndicator: "HCP",
                    title: word.course,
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

  Widget monthlyProgress(TextTheme theme, AppLocalizations word) {
    return defaultContainer(
        child: Column(
      children: [
        Text(
          word.monthlyProgress,
          style: theme.titleSmall,
        ),
        Text(
          word.monthlyProgressDescription,
          style: theme.labelLarge!.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    ));
  }
}
