import 'dart:async';

import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PlanDetailsScreen extends StatefulWidget {
  final int differenceDay;
  final DateTime start;
  final DateTime end;
  final DateTime? selectedDate;
  const PlanDetailsScreen({
    super.key,
    required this.differenceDay,
    required this.start,
    required this.end,
    this.selectedDate,
  });

  @override
  State<PlanDetailsScreen> createState() => _PlanDetailsScreenState();
}

class _PlanDetailsScreenState extends State<PlanDetailsScreen> {
  String durationString = "00 : 00";
  int duration = 0;
  late Timer _timer;
  bool isPaused = true;
  late ProfilProvider profileProvider;
  late PlanProvider planProvider;

  late BetterPlayerController _betterPlayerController;
  bool isTrainingFinished = false;
  final GlobalKey<State<StatefulWidget>> _betterPlayerKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    profileProvider = Provider.of<ProfilProvider>(context, listen: false);
    planProvider = Provider.of<PlanProvider>(context, listen: false);
    BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
      BetterPlayerDataSourceType.network,
      planProvider.currentTraining!.videoUrl!,
      videoFormat: BetterPlayerVideoFormat.hls,
      // cacheConfiguration: BetterPlayerCacheConfiguration(
      //   useCache: true,
      //   preCacheSize: 10 * 1024 * 1024,
      //   maxCacheSize: 10 * 1024 * 1024,
      //   maxCacheFileSize: 10 * 1024 * 1024,
      //   key: planProvider.currentTraining!.uuid!,
      // ),
    );
    _betterPlayerController = BetterPlayerController(
      BetterPlayerConfiguration(
        autoPlay: true,
        autoDispose: false,
        placeholder: CustomCachedImage(
          imageUrl: planProvider.currentTraining!.videoThumbnail!,
          defaultImageErrorPath: "${ConstantValue.baseUrl}/image/image.png",
          fit: BoxFit.contain,
        ),
        autoDetectFullscreenDeviceOrientation: true,
        autoDetectFullscreenAspectRatio: true,
        deviceOrientationsAfterFullScreen: [
          DeviceOrientation.portraitUp,
          DeviceOrientation.portraitDown,
        ],
        deviceOrientationsOnFullScreen: [
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ],
      ),
      betterPlayerDataSource: betterPlayerDataSource,
    );
    _betterPlayerController.setOverriddenFit(BoxFit.contain);
    _betterPlayerController.setBetterPlayerControlsConfiguration(
      const BetterPlayerControlsConfiguration(
        enableQualities: true,
        playerTheme: BetterPlayerTheme.material,
        enablePip: false,
      ),
    );
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await initParameter();
    });
  }

  @override
  void dispose() {
    _betterPlayerController.pause();
    _betterPlayerController.dispose();
    super.dispose();
  }

  Future<void> initParameter() async {
    duration = await getLastTrackSaved();
    setState(() {
      durationString = FormatStringUtils.formatDuration(duration);
    });
  }

  Future<int> getLastTrackSaved() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final lastTrack = sharedPreferences.getInt(_lastTrakey);
    if (lastTrack == null || lastTrack == 0) {
      return planProvider.currentTraining!.trainingRemainingDuration!;
    }
    return lastTrack;
  }

  Future<void> saveLastTrack() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setInt(_lastTrakey, duration);
  }

  String get _lastTrakey {
    return "track_${profileProvider.connectedEmail}_${planProvider.currentTraining!.id}";
  }

  void startTimer() {
    isPaused = false;
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        setState(
          () {
            durationString = FormatStringUtils.formatDuration(duration);
            if (duration > 0) {
              duration--;
              saveLastTrack();
            } else {
              _timer.cancel();
              isPaused = true;
            }
          },
        );
      },
    );
  }

  void nextVideo(String videoUrl) {
    _betterPlayerController.setupDataSource(
      BetterPlayerDataSource(
        BetterPlayerDataSourceType.network,
        videoUrl,
        // cacheConfiguration: BetterPlayerCacheConfiguration(
        //   useCache: true,
        //   preCacheSize: 10 * 1024 * 1024,
        //   maxCacheSize: 10 * 1024 * 1024,
        //   maxCacheFileSize: 10 * 1024 * 1024,
        //   key: planProvider.currentTraining!.uuid!,
        // ),
        placeholder: CustomCachedImage(
          imageUrl: planProvider.currentTraining!.videoThumbnail!,
          defaultImageErrorPath: "${ConstantValue.baseUrl}/image/image.png",
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  void pauseTimer() {
    setState(() {
      isPaused = true;
    });
    _timer.cancel();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<PlanProvider>(builder: (context, provider, child) {
      SchedulerBinding.instance.addPostFrameCallback(
        (_) {
          if (planProvider.hasError) {
            planProvider.resetError();
            DialogUtils.showMessageDialog(
              context,
              text: word.taskUnresolved,
              dialogType: DialogType.error,
              primaryButtonText: word.ok,
              autoCloseOnPrimaryButtonClicked: true,
            );
          }

          if (isTrainingFinished) {
            setState(() {
              isTrainingFinished = false;
            });
            Future.wait(
              [
                planProvider.getPlans(
                  startDate: widget.start,
                  endDate: widget.end,
                ),
                planProvider.getTrainingsOfTheDay(
                  date: widget.selectedDate!,
                ),
              ],
            );
            Future.delayed(const Duration(milliseconds: 900), () {
              Navigator.of(context).pop();
            });
          }
        },
      );
      return LoaderWrapper(
        isLoading: provider.isLoading,
        child: Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                CustomAppBar(
                  title: word.startTraining,
                  autoPop: isPaused ? true : false,
                  onPressed: () {
                    if (!isPaused) {
                      DialogUtils.showMessageDialog(
                        context,
                        text: word.taskUnresolved,
                        dialogType: DialogType.info,
                        primaryButtonText: word.ok,
                        autoCloseOnPrimaryButtonClicked: true,
                        primaryButtonAction: (ctx) {
                          planProvider
                              .updateProgress(
                            plan: planProvider.currentTraining!,
                            countDown: duration,
                          )
                              .then((value) {
                            Future.delayed(const Duration(milliseconds: 500),
                                () {
                              Navigator.of(context).pop();
                            });
                          });
                        },
                      );
                    }
                  },
                ),
                const SizedBox(
                  height: 24,
                ),
                BetterPlayer(
                  key: _betterPlayerKey,
                  controller: _betterPlayerController,
                ),
                Expanded(
                  child: Container(
                    color: ColorsPallete.blue80,
                    width: double.maxFinite,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 17,
                      vertical: 24,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              text:
                                  "${provider.currentTraining!.navigation}${provider.currentTraining!.sector!.isEmpty ? "/" : ""}/",
                              style: textTheme.displayMedium!.copyWith(
                                color: Colors.white,
                              ),
                              children: [
                                TextSpan(
                                  text: provider.currentTraining!.theme,
                                  style: textTheme.displayMedium!.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Visibility(
                            visible:
                                provider.currentTraining!.drill!.isNotEmpty,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(
                                  height: 30,
                                ),
                                Text(
                                  "${word.drill.toUpperCase()} :",
                                  style: textTheme.displayMedium!.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  provider.currentTraining!.drill!,
                                  style: textTheme.displayMedium!.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Visibility(
                            visible:
                                provider.currentTraining!.objectif!.isNotEmpty,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(
                                  height: 24,
                                ),
                                Text(
                                  "${word.goal.toUpperCase()} :",
                                  style: textTheme.displayMedium!.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  provider.currentTraining!.objectif!,
                                  style: textTheme.displayMedium!.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Visibility(
                  visible: widget.differenceDay == 0 &&
                      (provider.currentTraining!.successfulStatus ==
                          TrainingSuccessfulStatus.uncompleted),
                  child: Container(
                    color: Colors.white,
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 24,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  const Expanded(
                                      child: SizedBox(
                                    width: 1,
                                  )),
                                  SizedBox(
                                    width: 56,
                                    height: 56,
                                    child: IconButton(
                                      onPressed: () async {
                                        if (duration != 0) {
                                          if (isPaused) {
                                            startTimer();
                                          } else {
                                            pauseTimer();
                                            await provider.updateProgress(
                                              plan: provider.currentTraining!,
                                              countDown: duration,
                                            );
                                          }
                                        }
                                      },
                                      style: isPaused
                                          ? IconButton.styleFrom(
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(200),
                                              ),
                                              side: const BorderSide(
                                                color: ColorsPallete.blue80,
                                                width: 3,
                                              ),
                                            )
                                          : IconButton.styleFrom(
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(200),
                                              ),
                                              side: const BorderSide(
                                                color: ColorsPallete.red70,
                                                width: 3,
                                              ),
                                            ),
                                      icon: Icon(
                                        isPaused
                                            ? FontAwesomeIcons.play
                                            : FontAwesomeIcons.pause,
                                        // size: 24,
                                        color: isPaused
                                            ? ColorsPallete.blue80
                                            : ColorsPallete.red70,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              width: 18,
                            ),
                            Expanded(
                              child: Text(
                                durationString,
                                style: textTheme.titleMedium,
                              ),
                            )
                          ],
                        ),
                        const SizedBox(
                          height: 24,
                        ),
                        Visibility(
                          visible: (provider.currentTraining!.duration! >
                                  duration) &&
                              isPaused,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: CustomTextButton(
                                    text: word.successful,
                                    onPressed: () async {
                                      await Provider.of<PlanProvider>(context,
                                              listen: false)
                                          .updateSuccessPlan(
                                        plan: provider.currentTraining!,
                                        isSuccessful: true,
                                      )
                                          .then((onValue) {
                                        DialogUtils.showMessageDialog(
                                          context,
                                          text: word.congratulationMessage,
                                          dialogType: DialogType.success,
                                          primaryButtonText: word.nextExercice,
                                          autoCloseOnSencondButtonClicked: true,
                                          autoCloseOnPrimaryButtonClicked: true,
                                          primaryButtonIsVisible: (provider
                                              .trainingToDo.isNotEmpty),
                                          primaryButtonColor:
                                              ColorsPallete.blue80,
                                          secondaryButtonText:
                                              word.finishTraining,
                                          secondaryButtonColor:
                                              ColorsPallete.green60,
                                          primaryButtonAction: (ctx) async {
                                            provider.changeTrainingStatus(
                                              TrainingSuccessfulStatus.success,
                                            );
                                            provider.nextTraining();
                                            duration =
                                                await getLastTrackSaved();
                                            setState(() {
                                              durationString = FormatStringUtils
                                                  .formatDuration(duration);
                                              print("object");
                                            });
                                            nextVideo(
                                              provider
                                                  .currentTraining!.videoUrl!,
                                            );
                                          },
                                          secondaryButtonAction: (ctx) {
                                            setState(() {
                                              isTrainingFinished = true;
                                            });
                                          },
                                        );
                                      });
                                    },
                                  ),
                                ),
                                const SizedBox(
                                  width: 4,
                                ),
                                Expanded(
                                  child: CustomTextButton(
                                    text: word.failed,
                                    backgroundColor: ColorsPallete.red70,
                                    onPressed: () async {
                                      await Provider.of<PlanProvider>(context,
                                              listen: false)
                                          .updateSuccessPlan(
                                        plan: provider.currentTraining!,
                                        isSuccessful: false,
                                      )
                                          .then((onValue) {
                                        DialogUtils.showMessageDialog(
                                          context,
                                          text: word.deceptionMessage,
                                          dialogType: DialogType.info,
                                          primaryButtonText: word.nextExercice,
                                          autoCloseOnPrimaryButtonClicked: true,
                                          autoCloseOnSencondButtonClicked: true,
                                          primaryButtonIsVisible: (provider
                                              .trainingToDo.isNotEmpty),
                                          primaryButtonColor:
                                              ColorsPallete.blue80,
                                          secondaryButtonText:
                                              word.finishTraining,
                                          secondaryButtonColor:
                                              ColorsPallete.green60,
                                          primaryButtonAction: (ctx) async {
                                            provider.changeTrainingStatus(
                                              TrainingSuccessfulStatus.failed,
                                            );
                                            provider.nextTraining();
                                            duration =
                                                await getLastTrackSaved();
                                            setState(() {
                                              durationString = FormatStringUtils
                                                  .formatDuration(duration);
                                            });
                                            nextVideo(
                                              provider
                                                  .currentTraining!.videoUrl!,
                                            );
                                          },
                                          secondaryButtonAction: (ctx) {
                                            setState(() {
                                              isTrainingFinished = true;
                                            });
                                          },
                                        );
                                      });
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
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
}
