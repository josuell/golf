import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/models/testing/option_model.dart';
import 'package:inside_golf_mobile/app/screen/testing/practice/scoring_test_practice_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/expansion_tile_question.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/test_button.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import '../../../models/testing/test_model.dart';
import '../../../widgets/bar/custom_app_bar.dart';
import '../../../widgets/gallery/video/custom_better_player.dart';

class StartingTestPracticeScreen extends StatefulWidget {
  final TestModel choosingTest;
  const StartingTestPracticeScreen(this.choosingTest,{super.key});

  @override
  State<StartingTestPracticeScreen> createState() =>
      _StartingTestPracticeScreenState();
}

class _StartingTestPracticeScreenState
    extends State<StartingTestPracticeScreen> {
  BetterPlayerController? _betterPlayerController;
  late TestModel test;
  late List<OptionModel> models;

  @override
  void initState() {
    super.initState();
    test = widget.choosingTest;
    models = test.exerciseTest.options;
    BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
      BetterPlayerDataSourceType.network, '',
      // provider.subProgramDetails!.video!.videoUrl!,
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
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  SafeArea(
                    bottom: false,
                    child: CustomBetterPlayer(
                      controller: _betterPlayerController!,
                    ),
                  ),
                  Positioned(
                    top: 0,
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child:  CustomAppBar(
                        isWhite: true,
                        title: test.name,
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
                          test.exerciseTest.exerciseModel.titleExercise,test.exerciseTest.exerciseModel.questions),
                    ),
                    const Gap(17),
                    // SituationScreen(
                    //     testChoosing
                    // )
                    ListView.builder(
                      itemCount: models.length,
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return TestButton(
                            models[index],
                            onStartTest: (situation){
                              models[index].situationChoosen = situation;
                              pushScreenWithNavBar(
                                  context,
                                  ScoringTestPracticeScreen(
                                    test.name,
                                      models[index],
                                      test.exerciseTest.exerciseModel.isMiseEnJeu));
                            },
                          )
                        ;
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
  }
}
