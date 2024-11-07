import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/models/testing/course_type_model.dart';
import 'package:inside_golf_mobile/app/models/testing/situation_model.dart';
import 'package:inside_golf_mobile/app/screen/testing/practice/scoring_test_practice_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/expansion_tile_question.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/test_button.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import '../../../models/testing/test_model.dart';
import '../../../models/testing/type_question_model.dart';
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
  List<TestModel> testChoosing = [];
  late TestModel test;

  @override
  void initState() {
    super.initState();
    test = widget.choosingTest;
    testChoosing = [
      TestModel("Test putting - Distance", [
        TypeQuestionModel(1, '1. Choisir un test'),
        TypeQuestionModel(2,
            '2. Réaliser et noter vos scores en quelques instant'),
        TypeQuestionModel(
            1, '3. Profitez des corrections personnalisés'),
        TypeQuestionModel(4,
            '4. Votre test sera visible sur l\'ecran d\'accueil practice '),
      ], level: [LevelModel("1m"), LevelModel("3m")],
          situations: [SituationModel("Plat"),SituationModel("En Pentes")]),
      TestModel("Test putting - circuit 9T ou 18T sur un green", [
        TypeQuestionModel(1, '1. Choisir un test'),
        TypeQuestionModel(2,
            '2. Réaliser et noter vos scores en quelques instant'),
        TypeQuestionModel(
            1, '3. Profitez des corrections personnalisés'),
        TypeQuestionModel(4,
            '4. Votre test sera visible sur l\'ecran d\'accueil practice '),
      ],
          level: [LevelModel("Circuit 9T"), LevelModel("Circuit 18T")],
          situations: [SituationModel("Plat"),SituationModel("En Pentes")]),
      TestModel("Test putting - Stroke gained", [
        TypeQuestionModel(1, '1. Choisir un test'),
        TypeQuestionModel(2,
            '2. Réaliser et noter vos scores en quelques instant'),
        TypeQuestionModel(
            1, '3. Profitez des corrections personnalisés'),
        TypeQuestionModel(4,
            '4. Votre test sera visible sur l\'ecran d\'accueil practice '),
      ]),
    ];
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
                          "Connaissez vous votre niveau de jeu au Putting?",test.questions),
                    ),
                    const Gap(17),
                    ListView.builder(
                      itemCount: testChoosing.length,
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        return TestButton(
                            testChoosing[index],
                            onStartTest: (level){
                              testChoosing[index].levelChoosen = level;
                              pushScreenWithNavBar(
                                  context,
                                  ScoringTestPracticeScreen(
                                      testChoosing[index],/*(testChoosing[index].titleTest.compareTo("Test putting - Stroke gained")==0)?true:*/false));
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
