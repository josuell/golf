import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_provider.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/booster_page.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/tee_shot_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/my_score.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:provider/provider.dart';
import '../../../../utils/common.dart';
import '../../../../utils/dialog_utils.dart';
import '../../../models/testing/practice/option_model.dart';
import '../../../widgets/bar/custom_app_bar.dart';
import '../../../widgets/dialog/message_dialog.dart';
import '../../../widgets/gallery/video/custom_better_player.dart';

class ScoringTestPracticeScreen extends StatefulWidget {
  final OptionModel exerciseTest;
  final String titleTest;
  final BetterPlayerController? previousController;

  const ScoringTestPracticeScreen({
    required this.exerciseTest,
    required this.titleTest,
    this.previousController,
    super.key,
  });

  @override
  State<ScoringTestPracticeScreen> createState() => _ScoringTestPracticeScreenState();
}

class _ScoringTestPracticeScreenState extends State<ScoringTestPracticeScreen> {
  BetterPlayerController? _betterPlayerController;
  BetterPlayerController? _previousController;
  late OptionModel test;
  late String testName;
  final ScrollController _scrollController = ScrollController();
  bool forcePlay = false;
  final GlobalKey<State<StatefulWidget>> _betterPlayerKey = GlobalKey();
  final GlobalKey<State<StatefulWidget>> _myScoreKey = GlobalKey();
  final GlobalKey<State<StatefulWidget>> _teeShotKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    test = widget.exerciseTest;
    testName = widget.exerciseTest.name;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
        BetterPlayerDataSourceType.network,
        test.videoUrl,
        videoFormat: BetterPlayerVideoFormat.hls,
      );
      _betterPlayerController = BetterPlayerController(
        const BetterPlayerConfiguration(
          autoPlay: false,
          autoDispose: false,
          showPlaceholderUntilPlay: true,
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
      _previousController = widget.previousController;
      if (_previousController != null) {
        _previousController!.addEventsListener(_previousControllerListener);
      }
      _betterPlayerController!.addEventsListener(_betterPlayerControllerListener);
    });
  }

  void _betterPlayerControllerListener(BetterPlayerEvent event) {
    if ((event.betterPlayerEventType == BetterPlayerEventType.initialized) && !forcePlay) {
      _betterPlayerController!.play();
      setState(() {
        forcePlay = true;
      });
    }
  }

  void _previousControllerListener(BetterPlayerEvent event) {
    _previousController!.pause();
  }

  @override
  void dispose() {
    super.dispose();
    if (_betterPlayerController != null) {
      _betterPlayerController!.removeEventsListener(_betterPlayerControllerListener);
      _betterPlayerController!.pause();
      _betterPlayerController!.dispose();
    }
    if (_previousController != null) {
      _previousController!.removeEventsListener(_previousControllerListener);
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 500), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Scaffold(
      body: Consumer<TestingProvider>(
        builder: (context, testingProvider, child) {
          SchedulerBinding.instance.addPostFrameCallback(
            (_) {
              if (testingProvider.hasError) {
                testingProvider.resetErrorValue();
                DialogUtils.showMessageDialog(
                  context,
                  text: word.taskUnresolved,
                  dialogType: DialogType.error,
                  primaryButtonText: word.ok,
                  autoCloseOnPrimaryButtonClicked: true,
                );
              }
            },
          );

          return MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: const TextScaler.linear(.95),
            ),
            child: PopScope(
              canPop: true,
              child: LoaderWrapper(
                isLoading: testingProvider.isLoading,
                child: SafeArea(
                  child: ListView(
                    controller: _scrollController,
                    shrinkWrap: true,
                    children: [
                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 13.0),
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width,
                              child: CustomAppBar(
                                title: "${testingProvider.optionModel?.nameTestSelected} - $testName",
                                onPressed: () {
                                  _betterPlayerController!.pause();
                                },
                              ),
                            ),
                          ),
                          _betterPlayerController != null
                              ? SafeArea(
                                  bottom: false,
                                  child: CustomBetterPlayer(
                                    key: _betterPlayerKey,
                                    controller: _betterPlayerController!,
                                  ),
                                )
                              : AspectRatio(
                                  aspectRatio: 16 / 9,
                                  child: Container(
                                    color: Colors.black,
                                    height: double.maxFinite,
                                    width: double.maxFinite,
                                    child: const Center(
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                        ],
                      ),
                      (testingProvider.isTeeShot != null && testingProvider.isTeeShot!)
                          ? TeeShotScreen(
                              key: _teeShotKey,
                              onCallback: () {
                                setState(() {
                                  _scrollToBottom();
                                });
                              },
                            )
                          : MyScore(
                              key: _myScoreKey,
                              testingProvider.optionModel,
                              onCallback: () {
                                setState(() {
                                  _scrollToBottom();
                                });
                              },
                            ),
                      Visibility(
                        visible: testingProvider.recommendations != null,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: BoosterPage(
                            goPopUntil: word.start,
                            textButton: word.endingTest,
                            recommendationMessage: word.recommendation,
                            recommendations: testingProvider.recommendations,
                            suggestionMessage: "${word.booster} ${testingProvider.executedTest!.nameTest!}",
                            isSubscription: false,
                            previousController: _betterPlayerController,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
