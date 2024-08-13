import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/auth/provider/auth_provider.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:pod_player/pod_player.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PlanDetailsScreen extends StatefulWidget {
  const PlanDetailsScreen({
    super.key,
  });

  @override
  State<PlanDetailsScreen> createState() => _PlanDetailsScreenState();
}

class _PlanDetailsScreenState extends State<PlanDetailsScreen>
    with WidgetsBindingObserver {
  String durationString = "00 : 00";
  int duration = 0;
  late Timer _timer;
  bool isPaused = true;
  late AuthProvider authProvider;
  late PlanProvider planProvider;
  late final PodPlayerController controller;
  bool isInitialised = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    authProvider = Provider.of<AuthProvider>(context, listen: false);
    planProvider = Provider.of<PlanProvider>(context, listen: false);
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await initParameter();
    });
  }

  Future<void> initParameter() async {
    controller = PodPlayerController(
      playVideoFrom: initVideo(),
      podPlayerConfig: const PodPlayerConfig(
        autoPlay: true,
        isLooping: true,
        videoQualityPriority: [1080, 720, 480, 360],
      ),
    );
    await controller.initialise().then((onValue) {
      controller.play();
      setState(() {
        isInitialised = true;
      });
    });
    duration = await getLastTrackSaved();
    setState(() {
      durationString = FormatStringUtils.formatDuration(duration);
    });
  }

  PlayVideoFrom initVideo() {
    return PlayVideoFrom.vimeoPrivateVideos(
      FormatStringUtils.parseVimeoUrlToID(
        planProvider.currentTraining!.videoUrl!,
      ),
      httpHeaders: {'Authorization': 'Bearer ${ConstantValue.vimeoCredential}'},
    );
  }

  @override
  void dispose() {
    planProvider.updateProgress(
      plan: planProvider.currentTraining!,
      countDown: duration,
    );
    controller.dispose();
    WidgetsBinding.instance.removeObserver(this);
    saveLastTrack();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.detached ||
        state == AppLifecycleState.hidden) {
      saveLastTrack();
    }
  }

  Future<int> getLastTrackSaved() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final lastTrack = sharedPreferences.getInt(_lastTrakey);
    if (lastTrack == null) {
      return planProvider.currentTraining!.duration!;
    }
    return lastTrack;
  }

  Future<void> saveLastTrack() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setInt(_lastTrakey, duration);
  }

  String get _lastTrakey {
    return "track_${authProvider.connectedEmail}_${planProvider.currentTraining!.id}";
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
            } else {
              _timer.cancel();
            }
          },
        );
      },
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
            showDialog(
              context: context,
              builder: (_) => MessageDialog(
                text: word.taskUnresolved,
                dialogType: DialogType.error,
                primaryButtonText: word.ok,
                primaryButtonColor: ColorsPallete.green60,
                autoCloseOnPrimaryButtonClicked: true,
              ),
            );
          }
        },
      );
      return LoaderWrapper(
        isLoading: provider.isLoading,
        child: Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                CustomAppBar(title: word.startTraining),
                const SizedBox(
                  height: 24,
                ),
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: !isInitialised
                      ? Container(
                          color: Colors.black,
                          child: Center(
                            child: Stack(
                              alignment: Alignment.center,
                              fit: StackFit.expand,
                              children: [
                                Positioned.fill(
                                  child: CustomCachedImage(
                                    imageUrl: provider
                                            .currentTraining!.videoThumbnail ??
                                        "${ConstantValue.baseUrl}/image/image.png",
                                  ),
                                ),
                                const CircularProgressIndicator(
                                  color: Colors.white,
                                ),
                              ],
                            ),
                          ),
                        )
                      : PodVideoPlayer(
                          controller: controller,
                          matchVideoAspectRatioToFrame: true,
                          matchFrameAspectRatioToVideo: true,
                          videoThumbnail: DecorationImage(
                            fit: BoxFit.cover,
                            image: CachedNetworkImageProvider(
                              provider.currentTraining!.videoThumbnail ??
                                  "${ConstantValue.baseUrl}/image/image.png",
                            ),
                          ),
                        ),
                ),
                Expanded(
                  child: Container(
                    color: ColorsPallete.blue80,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 17,
                      vertical: 24,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    word.theme,
                                    style: textTheme.displayMedium!.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    "${provider.currentTraining!.theme!}-${provider.currentTraining!.sector!}",
                                    style: textTheme.displaySmall!.copyWith(
                                      color: Colors.white,
                                    ),
                                  )
                                ],
                              ),
                            ],
                          ),
                          RichText(
                            text: TextSpan(
                              text:
                                  "${provider.currentTraining!.navigation}/${provider.currentTraining!.theme}/",
                              style: textTheme.displayMedium!.copyWith(
                                color: Colors.white,
                              ),
                              children: [
                                TextSpan(
                                  text: provider.currentTraining!.sector,
                                  style: textTheme.displayMedium!.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          Text(
                            word.drill.toUpperCase(),
                            style: textTheme.displayMedium!.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Au practice, placer une serviette sous les deux bras et tourner pour améliorer votre connexion et votre contact de balle. ",
                            style: textTheme.displayMedium!.copyWith(
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(
                            height: 24,
                          ),
                          Text(
                            word.goal.toUpperCase(),
                            style: textTheme.displayMedium!.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Jouer 30 balles avec des contacts optimisés. En fonction de votre niveau, débuter en 1/2 swing puis en plein swing",
                            style: textTheme.displayMedium!.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Container(
                  color: Colors.white,
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 24,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 56,
                            height: 56,
                            child: IconButton(
                              onPressed: () async {
                                if (isPaused) {
                                  startTimer();
                                } else {
                                  pauseTimer();
                                  await provider.updateProgress(
                                    plan: provider.currentTraining!,
                                    countDown: duration,
                                  );
                                }
                              },
                              style: IconButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(200)),
                                side: const BorderSide(
                                  color: ColorsPallete.blue80,
                                  width: 3,
                                ),
                              ),
                              icon: Center(
                                child: Icon(
                                  isPaused
                                      ? FontAwesomeIcons.play
                                      : FontAwesomeIcons.pause,
                                  size: 24,
                                  color: ColorsPallete.blue80,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            width: 18,
                          ),
                          Text(
                            durationString,
                            style: textTheme.titleMedium,
                          )
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 24,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: CustomTextButton(
                                text: word.successful,
                                onPressed: () async {
                                  await Provider.of<PlanProvider>(context,
                                          listen: false)
                                      .updatSuccessPlan(
                                          plan: provider.currentTraining!,
                                          isSuccessful: true);
                                  showDialog(
                                    context: context,
                                    barrierDismissible: true,
                                    builder: (_) {
                                      return MessageDialog(
                                        text: word.congratulationMessage,
                                        dialogType: DialogType.success,
                                        primaryButtonText: word.nextExercice,
                                        primaryButtonIsVisible:
                                            provider.hasNextTraining,
                                        primaryButtonColor:
                                            ColorsPallete.blue80,
                                        secondaryButtonText:
                                            word.finishTraining,
                                        secondaryButtonColor:
                                            ColorsPallete.green60,
                                        primaryButtonAction: () {
                                          provider.nextTraining();
                                          controller.changeVideo(
                                            playVideoFrom: initVideo(),
                                          );
                                        },
                                        secondaryButtonAction: () {
                                          provider.trainingToDo = [];
                                          Navigator.pop(context);
                                        },
                                        autoCloseOnPrimaryButtonClicked: true,
                                        autoCloseOnSencondButtonClicked: true,
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                            const SizedBox(
                              width: 4,
                            ),
                            Expanded(
                              child: CustomTextButton(
                                text: word.notSuccessful,
                                backgroundColor: ColorsPallete.red70,
                                onPressed: () async {
                                  await Provider.of<PlanProvider>(context,
                                          listen: false)
                                      .updatSuccessPlan(
                                          plan: provider.currentTraining!,
                                          isSuccessful: false);
                                  showDialog(
                                    context: context,
                                    barrierDismissible: true,
                                    builder: (_) {
                                      return MessageDialog(
                                        text: word.deceptionMessage,
                                        dialogType: DialogType.error,
                                        primaryButtonText: word.nextExercice,
                                        primaryButtonIsVisible:
                                            provider.hasNextTraining,
                                        primaryButtonColor:
                                            ColorsPallete.blue80,
                                        secondaryButtonText:
                                            word.finishTraining,
                                        secondaryButtonColor:
                                            ColorsPallete.green60,
                                        primaryButtonAction: () {
                                          provider.nextTraining();
                                          controller.changeVideo(
                                            playVideoFrom: initVideo(),
                                          );
                                        },
                                        secondaryButtonAction: () {
                                          provider.trainingToDo = [];
                                          Navigator.pop(context);
                                        },
                                        autoCloseOnPrimaryButtonClicked: true,
                                        autoCloseOnSencondButtonClicked: true,
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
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
