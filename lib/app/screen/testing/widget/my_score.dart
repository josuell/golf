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
  List<Map<String, int?>> listSelectedScores = [];
  bool areScoresValid = false;
  late List<bool> areToursValid;
  late int nbTour;

  @override
  void initState() {
    super.initState();
    option = widget.option;
    nbTour = option.nbTour ?? 1;
    listSelectedScores = [
      for (int i = 0; i < nbTour; i++)
        for (var map in option.metadata.metadata)
          {for (var entry in map.entries) entry.key: null}
    ];

    print("LISTAA $listSelectedScores");
     areToursValid = List<bool>.filled(nbTour, false);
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
                      buildScore(nbTour, option.metadata.metadata),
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
      builder: (context, provider, child) {
        SchedulerBinding.instance.addPostFrameCallback((_) {
          if (provider.hasError) {
            provider.resetErrorValue();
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
                        print("value selected $value");
                        print("bool values $areToursValid");
                        setState(() {
                          if (value != null) {
                            selectedScores[key] = value;
                            listSelectedScores[index][key] = value;

                            print("index key $index $key");
                            print("listeoo $listSelectedScores");
                          }
                          areToursValid[index] =
                              checkScores(listSelectedScores[index]);
                        });


                        print("checkScores ${areToursValid[index]}");
                      },
                    ),
                    const Gap(32),
                    CustomButton(
                      borderColor: Colors.transparent,
                      backgroundColor: areToursValid[index]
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
                        if (areToursValid.every((value) => value)) {
                          provider.actionOnScoreValid([selectedScores]);
                        }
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

  bool checkScores(Map<String, int?> myMap) {
    return !myMap.values.any((value) => value == null);
  }

// bool checkScores(Map<String, List<int>> scoreModelList,int index) {
//   //Map<String, List<int>>   = option.metadata.metadata[0];
//   List<String> keys = scoreModelList.keys.toList();
//   List<String> selectedKeys = listSelectedScores[index].keys.toList();
//   return checkKeys(keys, selectedKeys);
// }
//
// bool checkKeys(List<String> scoreKeys, List<Map,String> selectedScoreKeys) {
//   return scoreKeys.length == selectedScoreKeys.length;
// }
}
