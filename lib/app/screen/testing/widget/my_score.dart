import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_provider.dart';
import 'package:inside_golf_mobile/app/models/testing/option_model.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/index_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/dropdown_score.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/situation_screen.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../../utils/dialog_utils.dart';
import '../../../constants/game_constants.dart';
import '../../../widgets/button/custom_button.dart';
import '../../../widgets/dialog/message_dialog.dart';

class MyScore extends StatefulWidget {
  final OptionModel option;

  const MyScore(this.option, {super.key});

  @override
  State<MyScore> createState() => _MyScoreState();
}

class _MyScoreState extends State<MyScore> {
  late OptionModel option;
  Map<String, int> selectedScores = {};
  bool areScoresValid = false;

  @override
  void initState() {
    super.initState();
    option = widget.option;
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TestingProvider>(builder: (context, testingProvider, _) {
      return Row(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Container(
                color: ColorsPallete.blue80,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SituationScreen(option.metadata.situation, (key) {
                        print("Key $key");
                        testingProvider.optionModel!.situationKey = key;
                      }),
                      const Gap(32),
                      const IndexScreen(),
                      buildScore(option.nbTour ?? 1, option.metadata.metadata),
                      const Gap(24),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    });
  }

  Widget buildScore(int countTour, List<Map<String, List<int>>> distances) {
    return Consumer<TestingProvider>(
      builder: (context, testingProvider, child) {
        SchedulerBinding.instance.addPostFrameCallback((_) {
          if (testingProvider.hasError) {
            testingProvider.resetErrorValue();
            var word;

            DialogUtils.showMessageDialog(
              context,
              text: word.taskUnresolved,
              dialogType: DialogType.error,
              primaryButtonText: word.ok,
              autoCloseOnPrimaryButtonClicked: true,
            );
          }
        });

        return Flexible(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(countTour, (index) {
              return Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Gap(32),
                    Visibility(
                      visible: countTour > 1,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Tour ${index + 1}",
                              style: Theme.of(context)
                                  .textTheme
                                  .displayLarge!
                                  .copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            const Gap(15),
                          ],
                        ),
                      ),
                    ),
                    DropdownScore(
                      distances,
                      onItemSelected: (key, value) {
                        if (value != null) {
                          selectedScores[key] = value;
                        }
                        setState(() => areScoresValid = checkScores());
                        print("selected scores $selectedScores");
                        print("checkScores $areScoresValid");
                      },
                    ),
                    const Gap(32),
                    CustomButton(
                      borderColor: Colors.transparent,
                      backgroundColor: areScoresValid
                          ? ColorsPallete.green80
                          : ColorsPallete.gray10,
                      text: Text(
                        "Valider mes scores".toUpperCase(),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      onPressed: () {
                        actionOnScoreValid(testingProvider);
                      },
                    ),
                  ],
                ),
              );
            }),
          ),
        );
      },
    );
  }

  void actionOnScoreValid(TestingProvider testingProvider) {
    if (areScoresValid) {
      double hcp = getHCPByGame(testingProvider);
      testingProvider.setHCP(hcp);
      testingProvider.setPoints(selectedScores.values.toList());
      testingProvider.optionModel!.selectedScores = selectedScores;
      testingProvider.setTestReadyToFinish();
      print("HCP :  $hcp");
      print("ready :  ${testingProvider.isTestReadyToFinish}");
      testingProvider.saveTesting(testingProvider.optionModel!.uuid!);
    }
  }

  bool checkScores() {
    Map<String, List<int>> scoreModelList = option.metadata.metadata[0];
    List<String> keys = scoreModelList.keys.toList();
    List<String> selectedKeys = selectedScores.keys.toList();
    return checkKeys(keys, selectedKeys);
  }

  bool checkKeys(List<String> scoreKeys, List<String> selectedScoreKeys) {
    return scoreKeys.length == selectedScoreKeys.length;
  }

  double getHCPByGame(TestingProvider testingProvider) {
    List<int> scores = selectedScores.values.toList();
    print("scores $scores");
    late double hcpResult;
    int gameId = testingProvider.gameId!;
    int gameTypeOption = testingProvider.gameTypeOption;
    print("gameType $gameTypeOption");
    switch (gameId) {
      case puttingId:
        hcpResult = getHCPPutting(testingProvider, gameTypeOption, scores);
        break;
      case chippingId:
        hcpResult = getHCPChipping(testingProvider, gameTypeOption, scores);
        break;
      case bunkerId:
        hcpResult = getHCPBunker(testingProvider, gameTypeOption, scores);
        break;
      case wedgingId:
        hcpResult = testingProvider.getHCPWedging(scores);
        break;
      case swingId:
        hcpResult = getHCPSwing(testingProvider,scores);
        break;
      case drivingId:
        hcpResult = testingProvider.getHCPPutting1m(scores);
        break;
    }
    return hcpResult;
  }

  double getHCPPutting(
      TestingProvider testingProvider, int gameTypeOption, List<int> scores) {
    double hcpResult = 0.0;
    switch (gameTypeOption) {
      case putting1mId:
      case putting1m5Id:
        print("ID putting1mId");
        hcpResult = testingProvider.getHCPPutting1m(scores);
        break;
      case putting2mId:
      case putting3mId:
        print("ID putting2mId");
        hcpResult = testingProvider.getHCPPutting2m(scores);
        break;
      case putting3m9mId:
        print("ID 3 à 9");
        hcpResult = testingProvider.getHCPPutting3m9m(scores);
        break;
      case puttingSlopesId:
        print("ID Putt en pentes");
        hcpResult = testingProvider.getHCPPuttingSlopes(scores);
        break;
      case putting10mMoreId:
        print("ID plus de 10");
        hcpResult = testingProvider.getHCPPutting10mMore(scores);
        break;
      case putting9HolesId:
        print("ID circuit 9 trous");
        hcpResult = testingProvider.getHCPPutting9Holes(scores);
        break;
      case putting18HolesId:
        print("ID circuit 18 trous");
        hcpResult = testingProvider.getHCPPutting18Holes(scores);
        break;
    }
    return hcpResult;
  }
}

double getHCPChipping(
    TestingProvider testingProvider, int gameTypeOption, List<int> scores) {
  double hcpResult = 0.0;
  String situationKey = testingProvider.optionModel!.situationKey!;
  bool isRough = situationKey == roughKey;
  switch (gameTypeOption) {
    case rollingChip10m:
      hcpResult = testingProvider.getHCPRollingChip10m(scores);
      break;
    case rollingChip20m:
    case rollingChip30m:
      hcpResult = testingProvider.getHCPRollingChip20m30m(scores);
      break;
    case highChip10m:
    case highChip20m:
      hcpResult = isRough
          ? testingProvider.getHCPHighChipRough(scores)
          : testingProvider.getHCPHighChip(scores);
      break;
    case highChip15m:
      hcpResult = testingProvider.getHCPHighChipRough(scores);
      break;
    case highChip25m:
      hcpResult = testingProvider.getHCPHighChip(scores);
      break;
    case lobChip10m:
    case lobChip15m:
    case lobChip20m:
      hcpResult = testingProvider.getHCPLobChip(scores);
      break;
  }
  return hcpResult;
}

double getHCPBunker(
    TestingProvider testingProvider, int gameTypeOption, List<int> scores) {
  double hcpResult = 0.0;
  switch (gameTypeOption) {
    case bunker5mId:
    case bunker10mId:
      hcpResult = testingProvider.getHCPBunker10mLess(scores);
      break;
    case bunker15mId:
    case bunker20mId:
    case bunker25mId:
    case bunker30mId:
      hcpResult = testingProvider.getHCPBunker10mPlus(scores);
      break;
  }
  return hcpResult;
}

double getHCPWedging(
    TestingProvider testingProvider, int gameTypeOption, List<int> scores) {
  double hcpResult = 0.0;
  switch (gameTypeOption) {
    case wedging30m:
      hcpResult = testingProvider.getHCPBunker10mLess(scores);
      break;
    case bunker10mId:
      hcpResult = testingProvider.getHCPBunker10mLess(scores);
      break;
    case bunker15mId:
    case bunker20mId:
    case bunker25mId:
    case bunker30mId:
      hcpResult = testingProvider.getHCPBunker10mPlus(scores);
      break;
  }
  return hcpResult;
}

double getHCPSwing(TestingProvider testingProvider, List<int> scores) {
  double hcpResult = 0.0;
  int typeId = testingProvider.typeId;
  print("TypeId $typeId");
  if (typeId == 0) {
    hcpResult = testingProvider.getHCPSwing(scores);
  } else {
    hcpResult = testingProvider.getHCPHolesSwing(scores);
  }
  return hcpResult;
}
