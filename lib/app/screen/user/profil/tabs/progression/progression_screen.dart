import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/features/user/provider/progression_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/add/step_plan_model.dart';
import 'package:inside_golf_mobile/app/models/progression/chart_data.dart';
import 'package:inside_golf_mobile/app/models/progression/current_hcp_model.dart';
import 'package:inside_golf_mobile/app/models/progression/mounth_progression_model.dart';
import 'package:inside_golf_mobile/app/widgets/button/upload_video_button.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/progress/custom_circular_progress.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/widgets/score_goal.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/widgets/secteur_container.dart';
import 'package:inside_golf_mobile/utils/calcul_utils.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/button/share_friends_button.dart';
import 'package:inside_golf_mobile/app/widgets/divider/default_divider.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../../../widgets/dialog/message_dialog.dart';

class ProgressionScreen extends StatefulWidget {
  const ProgressionScreen({super.key});

  @override
  State<ProgressionScreen> createState() => _ProgressionScreenState();
}

class _ProgressionScreenState extends State<ProgressionScreen> with TickerProviderStateMixin {
  bool isSelectionMode = false;
  final ScrollController _scrollController = ScrollController();
  List<String> months = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    months = getAbbreviatedMonths();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await getProgressionData();
    });
  }

  Future<void> getProgressionData() async {
    setState(() {
      isLoading = true;
    });
    ProgressionProvider progressionProvider = Provider.of<ProgressionProvider>(context, listen: false);
    Future.wait(
      [
        progressionProvider.getObjective(),
        progressionProvider.getVideoSwing(),
        progressionProvider.getCurveProgressionStats(),
        progressionProvider.getCurrentHCP(),
      ],
    ).then((value) {
      setState(() {
        isLoading = false;
      });
    });
  }

  Future<void> uploadVideo(
    ProgressionProvider provider, {
    required File video,
    required File thumbnail,
  }) async {
    await provider.uploadVideo(video, thumbnail).then((value) {
      provider.getVideoSwing();
    }).catchError((value) {
      DialogUtils.showMessageDialog(
        context,
        text: AppLocalizations.of(context)!.uploadVideoError,
        dialogType: DialogType.error,
        primaryButtonText: AppLocalizations.of(context)!.retry,
        primaryButtonColor: ColorsPallete.blue80,
        addCancelButton: true,
        primaryButtonAction: (context) {
          uploadVideo(provider, video: video, thumbnail: thumbnail);
        },
      );
    });
  }

  Future<void> removeVideo(ProgressionProvider provider, {required String uuid}) async {
    await provider.removeVideo(uuid).then((value) {
      provider.getVideoSwing();
    }).catchError((value) {
      DialogUtils.showMessageDialog(
        context,
        text: AppLocalizations.of(context)!.uploadVideoError,
        dialogType: DialogType.error,
        primaryButtonText: AppLocalizations.of(context)!.retry,
        primaryButtonColor: ColorsPallete.blue80,
        addCancelButton: true,
        primaryButtonAction: (context) {
          removeVideo(provider, uuid: uuid);
        },
      );
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  List<String> getAbbreviatedMonths() {
    List<String> abbreviatedMonths = [];
    for (int i = 1; i <= 12; i++) {
      String abbreviatedMonth = DateFormat.MMM().format(DateTime(0, i));
      abbreviatedMonths.add(abbreviatedMonth);
    }
    return abbreviatedMonths;
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme theme = Theme.of(context).textTheme;
    return Consumer<ProgressionProvider>(builder: (context, progressionProvider, _) {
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
          isLoading: progressionProvider.isLoading || isLoading,
          child: RefreshIndicator(
            displacement: 100,
            edgeOffset: 10,
            onRefresh: () async {
              getProgressionData();
            },
            child: ListView(
              shrinkWrap: true,
              key: const PageStorageKey('progression-screen-scroll-key'),
              controller: _scrollController,
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    setState(() {
                      isSelectionMode = false;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(top: 70),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.start, children: [
                        defaultContainer(child: const SecteurContainer()),
                        defaultContainer(child: const ScoringGoal()),
                        currentLevelSection(theme, word, currentHCP: progressionProvider.currentHCP),
                        monthlyProgress(theme, word, monthProgression: progressionProvider.monthProgressionModel),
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
                              GridView(
                                shrinkWrap: true,
                                key: const PageStorageKey("upload-video-progression-key"),
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisSpacing: 10,
                                  crossAxisSpacing: 10,
                                ),
                                children: [
                                  UploadVideoButton(
                                    openCamera: true,
                                    enableThumbnailClicked: true,
                                    isVideoUploaded: true,
                                    modeSelection: isSelectionMode,
                                    video: progressionProvider.swingVideos.isNotEmpty
                                        ? UnderSubThemeModel(
                                            videoUuid: progressionProvider.swingVideos.first.uuid,
                                            videoUrl: progressionProvider.swingVideos.first.videoUrl,
                                            videoThumbnail: progressionProvider.swingVideos.first.videoThumbnail,
                                            isEnabled: true,
                                          )
                                        : null,
                                    onSelectionMode: (mode) {
                                      setState(() {
                                        isSelectionMode = mode;
                                      });
                                    },
                                    onCapturing: (video, thumbnail) {
                                      uploadVideo(progressionProvider, video: video, thumbnail: thumbnail);
                                    },
                                    onDelete: (video) {
                                      removeVideo(progressionProvider, uuid: video!.videoUuid!);
                                    },
                                  ),
                                  UploadVideoButton(
                                    openCamera: true,
                                    enableThumbnailClicked: true,
                                    isVideoUploaded: true,
                                    modeSelection: isSelectionMode,
                                    video: progressionProvider.swingVideos.length >= 2
                                        ? UnderSubThemeModel(
                                            videoUuid: progressionProvider.swingVideos.last.uuid,
                                            videoUrl: progressionProvider.swingVideos.last.videoUrl,
                                            videoThumbnail: progressionProvider.swingVideos.last.videoThumbnail,
                                            isEnabled: true,
                                          )
                                        : null,
                                    onSelectionMode: (mode) {
                                      setState(() {
                                        isSelectionMode = mode;
                                      });
                                    },
                                    onCapturing: (video, thumbnail) {
                                      uploadVideo(progressionProvider, video: video, thumbnail: thumbnail);
                                    },
                                    onDelete: (video) {
                                      removeVideo(progressionProvider, uuid: video!.videoUuid!);
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 25),
                          child: const ShareWithFriendsButton(),
                        )
                      ]),
                    ),
                  ),
                ),
              ],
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

  Widget currentLevelSection(TextTheme theme, AppLocalizations word, {required CurrentHCPModel currentHCP}) {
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
                    labelValue: currentHCP.practice != null ? currentHCP.practice!.toStringAsFixed(1) : "-",
                    percent: currentHCP.practice != null ? (CalculUtils.changeHCPtoPercent(currentHCP.practice)! / 100) : 0,
                    labelIndicator: "HCP",
                    color: ColorsPallete.blue80,
                    title: word.practice,
                  ),
                ),
                Expanded(
                  child: CustomCircularProgress(
                    labelValue: currentHCP.course != null ? currentHCP.course!.toStringAsFixed(1) : "-",
                    percent: currentHCP.course != null ? (CalculUtils.changeHCPtoPercent(currentHCP.course)! / 100) : 0,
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

  Widget monthlyProgress(TextTheme theme, AppLocalizations word, {required MonthProgressionModel monthProgression}) {
    return defaultContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            word.monthlyProgress,
            style: theme.titleSmall,
          ),
          Text(
            word.monthlyProgressDescription,
            style: theme.labelLarge!.copyWith(fontWeight: FontWeight.bold),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Stack(
                children: [
                  SfCartesianChart(
                    primaryXAxis: CategoryAxis(
                      labelStyle: theme.displaySmall!.copyWith(
                        color: ColorsPallete.gray60,
                      ),
                    ),
                    primaryYAxis: NumericAxis(
                      minimum: -10,
                      maximum: 55,
                      interval: 5,
                      labelStyle: theme.displaySmall!.copyWith(
                        fontWeight: FontWeight.bold,
                        color: ColorsPallete.gray60,
                      ),
                    ),
                    series: getSeries(monthProgression: monthProgression),
                  ),
                  Positioned(
                    left: 10,
                    bottom: 10,
                    child: Text(
                      "Hcp",
                      style: theme.displaySmall!.copyWith(
                        fontWeight: FontWeight.bold,
                        color: ColorsPallete.gray60,
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ...[
                      if (monthProgression.practice != null)
                        Row(
                          children: [
                            Container(
                              width: 25,
                              height: 3,
                              color: ColorsPallete.blue80,
                            ),
                            const Gap(5),
                            Text(
                              word.practice,
                              style: theme.displaySmall!.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      if (monthProgression.parcours != null)
                        Row(
                          children: [
                            Container(
                              width: 25,
                              height: 3,
                              color: ColorsPallete.blue30,
                            ),
                            const Gap(5),
                            Text(
                              word.practice,
                              style: theme.displaySmall!.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      if (monthProgression.physique != null)
                        Row(
                          children: [
                            Container(
                              width: 25,
                              height: 3,
                              color: ColorsPallete.green,
                            ),
                            const Gap(5),
                            Text(
                              word.practice,
                              style: theme.displaySmall!.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                    ]
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  List<CartesianSeries> getSeries({required MonthProgressionModel monthProgression}) {
    List<CartesianSeries> series = [];
    if (monthProgression.practice != null) {
      series.addAll(getMonthSeries(monthProgression.practice!, ColorsPallete.blue80));
    }
    if (monthProgression.parcours != null) {
      series.addAll(getMonthSeries(monthProgression.parcours!, ColorsPallete.blue30));
    }
    if (monthProgression.physique != null) {
      series.addAll(getMonthSeries(monthProgression.physique!, ColorsPallete.green));
    }
    return series;
  }

  List<LineSeries<ChartData, String>> getMonthSeries(List<MonthAverageModel> monthAverages, Color? color) {
    List<LineSeries<ChartData, String>> series = [];
    series.add(
      LineSeries<ChartData, String>(
        color: color,
        markerSettings: MarkerSettings(
          isVisible: true,
          borderColor: color,
        ),
        dataSource: List.generate(
          months.length,
          (index) => ChartData(xValue: months[index], yValue: monthAverages[index].hcp),
        ),
        xValueMapper: (ChartData data, _) => data.xValue,
        yValueMapper: (ChartData data, _) => data.yValue,
      ),
    );

    return series;
  }
}
