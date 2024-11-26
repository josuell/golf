import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_provider.dart';
import 'package:inside_golf_mobile/app/models/testing/testing_model.dart';
import 'package:inside_golf_mobile/app/screen/testing/practice/scoring_test_practice_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/expansion_tile_question.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/test_button.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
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
  State<StartingTestPracticeScreen> createState() => _StartingTestPracticeScreenState();
}

class _StartingTestPracticeScreenState extends State<StartingTestPracticeScreen> {
  BetterPlayerController? _betterPlayerController;
  late TestModel test;
  List<TestingModel> models = [];
  String urlVideo = "";

  @override
  void initState() {
    super.initState();
    test = widget.choosingTest;

    // if (provider.executedTest != null) {
    //   test = provider.executedTest!;
    models = test.testing;
    urlVideo = test.videoUrl!;
    // }
    BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
      BetterPlayerDataSourceType.network,
      urlVideo,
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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Scaffold(
      // appBar: AppBar(
      //   toolbarHeight: 0,
      // ),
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
                            child: ExpansionTileQuestion(test.description,test.subDescription),
                          ),
                          ListView.builder(
                            itemCount: models.length,
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemBuilder: (ctx, index) {
                              return TestButton(
                                models[index],
                                onStartTest: (situation, optionId) async {
                                  await testingProvider.getTestDetail(situation.uuid).then((value) {
                                    testingProvider.optionModel!.uuid = situation.uuid;
                                    testingProvider.typeId = index;
                                    testingProvider.optionId = optionId;
                                    testingProvider.setGameTypeOption();
                                    testingProvider.optionModel!.setMaxScore();
                                    testingProvider.setNameTest(models[index].title);
                                    _betterPlayerController!.pause();
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => ScoringTestPracticeScreen(
                                          exerciseTest: testingProvider.optionModel!,
                                          titleTest: testingProvider.executedTest!.videoTitle,
                                          previousController: _betterPlayerController!,
                                        ),
                                      ),
                                    );
                                  });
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
        },
      ),
    );
  }
}
