import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/booster_page.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/mise_en_jeu_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/my_score.dart';
import '../../../models/testing/option_model.dart';
import '../../../widgets/bar/custom_app_bar.dart';
import '../../../widgets/gallery/video/custom_better_player.dart';

class ScoringTestPracticeScreen extends StatefulWidget {
  final String testName;
  final bool isPlayGame;
  final OptionModel exerciseTest;

  const ScoringTestPracticeScreen(
      this.testName, this.exerciseTest, this.isPlayGame,
      {super.key});

  @override
  State<ScoringTestPracticeScreen> createState() =>
      _ScoringTestPracticeScreenState();
}

class _ScoringTestPracticeScreenState extends State<ScoringTestPracticeScreen> {
  BetterPlayerController? _betterPlayerController;
  late OptionModel test;
  bool playGame = false;
  late String testName;

  @override
  void initState() {
    super.initState();
    test = widget.exerciseTest;
    playGame = widget.isPlayGame;
    testName = widget.testName;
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
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 13.0),
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: CustomAppBar(
                    // isWhite: true,
                    title:
                        "$testName - ${test.nomOption} ${(test.situationChoosen != null) ? " - " "${test.situationChoosen!.nameCourse}" : ""}",
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 60.0),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SafeArea(
                      bottom: false,
                      child: CustomBetterPlayer(
                        controller: _betterPlayerController!,
                      ),
                    ),
                    (playGame)
                        ? const MiseEnJeuScreen()
                        : MyScore(test.situationChoosen!),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Visibility(
                          visible: true, child: BoosterPage(testName)),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
