import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/user/provider/progression_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/add/step_plan_model.dart';
import 'package:inside_golf_mobile/app/models/progression/mounth_progression_model.dart';
import 'package:inside_golf_mobile/app/widgets/button/upload_video_button.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/progress/custom_circular_progress.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/widgets/score_goal.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/widgets/secteur_container.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/button/share_friends_button.dart';
import 'package:inside_golf_mobile/app/widgets/divider/default_divider.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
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

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await getProgressionData();
    });
  }

  Future<void> getProgressionData() async {
    ProgressionProvider progressionProvider = Provider.of<ProgressionProvider>(context, listen: false);
    Future.wait(
      [
        progressionProvider.getObjective(),
        progressionProvider.getVideoSwing(),
      ],
    );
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
          isLoading: progressionProvider.isLoading,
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
          SfCartesianChart(
            primaryXAxis: const CategoryAxis(),
            primaryYAxis: const NumericAxis(
              minimum: -10,
              maximum: 55,
              interval: 5,
            ),
            legend: Legend(),
            series: <CartesianSeries>[
              LineSeries<ChartData, String>(
                markerSettings: const MarkerSettings(isVisible: true),
                dataSource: [
                  ChartData(xValue: "Jan", yValue: 10),
                  ChartData(xValue: "Fev", yValue: null),
                  ChartData(xValue: "Mars", yValue: null),
                  ChartData(xValue: "Avril", yValue: null),
                  ChartData(xValue: "Mai", yValue: 12),
                  ChartData(xValue: "Juin", yValue: null),
                  ChartData(xValue: "Juill", yValue: null),
                  ChartData(xValue: "Août", yValue: null),
                  ChartData(xValue: "Sept", yValue: null),
                  ChartData(xValue: "Oct", yValue: null),
                  ChartData(xValue: "Nov", yValue: null),
                  ChartData(xValue: "Dec", yValue: -6),
                ],
                xValueMapper: (data, _) => data.xValue,
                yValueMapper: (data, _) => data.yValue,
              ),
              LineSeries<ChartData, String>(
                markerSettings: MarkerSettings(isVisible: true),
                dataSource: [
                  ChartData(xValue: "Jan", yValue: 12),
                  ChartData(xValue: "Fev", yValue: 5),
                  ChartData(xValue: "Mars", yValue: 0),
                  ChartData(xValue: "Avril", yValue: -5),
                  ChartData(xValue: "Mai", yValue: 8),
                  ChartData(xValue: "Juin", yValue: 9),
                  ChartData(xValue: "Juill", yValue: -6),
                  ChartData(xValue: "Août", yValue: 7),
                  ChartData(xValue: "Sept", yValue: 5),
                  ChartData(xValue: "Oct", yValue: 10),
                  ChartData(xValue: "Nov", yValue: 10),
                  ChartData(xValue: "Dec", yValue: 12),
                ],
                xValueMapper: (data, _) => data.xValue,
                yValueMapper: (data, _) => data.yValue,
              ),
            ],
          )
        ],
      ),
    );
  }
}
