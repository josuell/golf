import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_provider.dart';
import 'package:inside_golf_mobile/app/models/testing/level_model.dart';
import 'package:inside_golf_mobile/app/models/testing/option_model.dart';
import 'package:inside_golf_mobile/app/models/testing/testing_model.dart';
import 'package:inside_golf_mobile/app/screen/testing/practice/scoring_test_practice_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/expansion_tile_question.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/test_button.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';
import '../../../../utils/common.dart';
import '../../../../utils/dialog_utils.dart';
import '../../../models/testing/test_model.dart';
import '../../../widgets/bar/custom_app_bar.dart';
import '../../../widgets/dialog/message_dialog.dart';
import '../../../widgets/gallery/video/custom_better_player.dart';

class StartingTestPracticeScreen extends StatefulWidget {
  final TestModel choosingTest;

  const StartingTestPracticeScreen(this.choosingTest, {super.key});

  @override
  State<StartingTestPracticeScreen> createState() =>
      _StartingTestPracticeScreenState();
}

class _StartingTestPracticeScreenState
    extends State<StartingTestPracticeScreen> {
  BetterPlayerController? _betterPlayerController;
  late TestModel test;
  late List<TestingModel> models;

  @override
  void initState() {
    super.initState();
    test = widget.choosingTest;
    models = test.testing;
    var provider = Provider.of<TestingProvider>(context, listen: false);
    BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
      BetterPlayerDataSourceType.network,'',
      // provider.,
      videoFormat: BetterPlayerVideoFormat.hls,
    );
    _betterPlayerController = BetterPlayerController(
      const BetterPlayerConfiguration(
        autoPlay: true,
        showPlaceholderUntilPlay: true,
        autoDispose: false,
        // placeholder: CustomCachedImage(
        //   imageUrl: provider.subProgramDetails!.video!.thumbnail!,
        //   defaultImageErrorPath: "${ConstantValue.baseUrl}/image/image.png",
        //   fit: BoxFit.contain,
        // ),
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
  }

  @override
  void dispose() {
    _betterPlayerController!.pause();
    _betterPlayerController!.dispose();
    // _betterPlayerController!.removeEventsListener(_previousControllerListener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Scaffold(
      // appBar: AppBar(
      //   toolbarHeight: 0,
      // ),
      body: Consumer<TestingProvider>(builder: (context, testingProvider, child) {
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
        return LoaderWrapper(
          isLoading: testingProvider.isLoading,
          child: AnnotatedRegion<SystemUiOverlayStyle>(
            value: SystemUiOverlayStyle.light,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      CustomBetterPlayer(
                        controller: _betterPlayerController!,
                      ),
                      Positioned(
                        top: 40,
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: const CustomAppBar(
                            isWhite: true,
                            title: ""/*test.name*/,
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
                          padding: const EdgeInsets.all(8.0),
                          child: ExpansionTileQuestion(
                              test.videoTitle,
                              test.description),
                        ),
                        const Gap(17),
                        ListView.builder(
                          itemCount: models.length,
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return TestButton(
                              models[index],
                              onStartTest: (situation) {
                                // models[index].situationChoosen = situation;
                                // pushScreen(context, screen: ScoringTestPracticeScreen(
                                //     test.videoTitle,
                                //     models[index],
                                //     test.exerciseTest.exerciseModel
                                //         .isMiseEnJeu)
                                // );

                              },
                            );
                          },
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      },),
    );
  }
}
