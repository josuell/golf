import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_provider.dart';
import 'package:inside_golf_mobile/app/screen/testing/practice/scoring_test_practice_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/expansion_tile_question.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/test_button.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:provider/provider.dart';
import '../../../../utils/common.dart';
import '../../../../utils/dialog_utils.dart';
import '../../../models/testing/practice/test_model.dart';
import '../../../models/testing/practice/testing_model.dart';
import '../../../widgets/bar/custom_app_bar.dart';
import '../../../widgets/dialog/message_dialog.dart';
import '../../../widgets/gallery/video/custom_better_player.dart';

class StartingTestPracticeScreen extends StatefulWidget {
  final TestModel choosingTest;
  final BetterPlayerController? previousController;

  const StartingTestPracticeScreen({
    super.key,
    required this.choosingTest,
    this.previousController,
  });

  @override
  State<StartingTestPracticeScreen> createState() => _StartingTestPracticeScreenState();
}

class _StartingTestPracticeScreenState extends State<StartingTestPracticeScreen> {
  BetterPlayerController? _betterPlayerController;
  BetterPlayerController? _previousController;
  late TestModel test;
  List<TestingModel> models = [];
  String urlVideo = "";
  bool forcePlay = false;
  final GlobalKey<State<StatefulWidget>> _betterPlayerKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    test = widget.choosingTest;
    models = test.testing;
    urlVideo = test.videoUrl!;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
        BetterPlayerDataSourceType.network,
        urlVideo,
        videoFormat: BetterPlayerVideoFormat.hls,
      );
      _betterPlayerController = BetterPlayerController(
        const BetterPlayerConfiguration(
          autoPlay: false,
          showPlaceholderUntilPlay: true,
          autoDispose: false,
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
    if (event.betterPlayerEventType == BetterPlayerEventType.play) {
      _previousController!.pause();
    }
  }

  @override
  void dispose() {
    if (_betterPlayerController != null) {
      _betterPlayerController!.removeEventsListener(_betterPlayerControllerListener);
      _betterPlayerController!.pause();
      _betterPlayerController!.dispose();
    }
    if (_previousController != null) {
      _previousController!.removeEventsListener(_previousControllerListener);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Consumer<TestingProvider>(
          builder: (context, provider, child) {
            SchedulerBinding.instance.addPostFrameCallback(
              (_) {
                if (provider.hasError) {
                  provider.resetErrorValue();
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
              child: LoaderWrapper(
                isLoading: provider.isLoading,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          _betterPlayerController != null
                              ? CustomBetterPlayer(
                                  key: _betterPlayerKey,
                                  controller: _betterPlayerController!,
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
                          Positioned(
                            top: 40,
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width,
                              child: const CustomAppBar(
                                isWhite: true,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              child: ExpansionTileQuestion(test.description, test.subDescription),
                            ),
                            ListView.builder(
                              key: const PageStorageKey('test'),
                              itemCount: models.length,
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              padding: const EdgeInsets.only(top: 21),
                              itemBuilder: (ctx, index) {
                                return TestButton(
                                  models[index],
                                  onStartTest: (situation, optionId) async {
                                    _betterPlayerController!.pause();
                                    provider.resetTestOptions();
                                    provider.getTestDetail(situation.uuid).then((value) {
                                      provider.setupTestOptions(situation, index, optionId, models[index].title);
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (_) => ScoringTestPracticeScreen(
                                            exerciseTest: provider.optionModel!,
                                            titleTest: provider.executedTest!.videoTitle,
                                            previousController: _betterPlayerController!,
                                          ),
                                        ),
                                      );
                                    });
                                  },
                                );
                              },
                            ),
                            const Gap(28),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
