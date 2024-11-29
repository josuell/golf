import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_provider.dart';
import 'package:inside_golf_mobile/app/models/testing/option_model.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/index_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/dropdown_score.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/situation_screen.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../../utils/common.dart';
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
  List<Map<String,List<int>>> metaData = [];
  bool areScoresValid = false;
  late List<bool> areToursValid;
  late int nbTour;
  int activeIndex = 0;

  @override
  void initState() {
    super.initState();
    option = widget.option;
    nbTour = option.nbTour ?? 1;
    metaData = option.metadata.metadata;
      listSelectedScores = [
        for (int i = 0; i < nbTour; i++)
          for (var map in option.metadata.metadata) {for (var entry in map.entries) entry.key: null}
      ];
    areToursValid = List<bool>.filled(nbTour, false);
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Consumer<TestingProvider>(builder: (context, testingProvider, _) {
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
        child: Row(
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
                        SituationScreen(testingProvider.optionModel!.metadata.situation, (key) {
                          testingProvider.optionModel!.situationKey = key;
                        }),
                        const Gap(32),
                        const IndexScreen(),
                        buildScore(nbTour, metaData),
                        const Gap(24),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget buildScore(int countTour, List<Map<String, List<int?>>> distances) {
    AppLocalizations word = AppLocalizations.of(context)!;

    return Consumer<TestingProvider>(
      builder: (context, provider, child) {
        return ListView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: List.generate(countTour, (index) {

            final isCurrentLevelActive = index <= activeIndex;

            return IgnorePointer(
              ignoring: !isCurrentLevelActive,
              child: Opacity(
                opacity: isCurrentLevelActive ? 1.0 : 0.5,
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
                              "${word.round} ${index + 1}",
                              style: Theme
                                  .of(context)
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
                    // DropdownScore avec conservation des données
                    DropdownScore(
                      distances,
                      onItemSelected: (key, value) {
                        setState(() {
                          if (value != null) {
                            selectedScores[key] = value;
                            listSelectedScores[index][key] = value;
                          }
                          areToursValid[index] =
                              checkScores(listSelectedScores[index]);
                        });
                      },
                      initialScores: listSelectedScores[index],
                    ),
                    const Gap(32),
                    CustomButton(
                      borderColor: Colors.transparent,
                      backgroundColor: areToursValid[index]
                          ? ColorsPallete.green80
                          : ColorsPallete.gray10,
                      text: Text(
                        ((index + 1 < countTour)
                            ? word.validateTour
                            : word.validateScore)
                            .toUpperCase(),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      onPressed: () {
                        if (areToursValid[index]) {
                          setState(() {
                            // Activer le tour suivant
                            activeIndex = index + 1;
                          });
                        }

                        if (areToursValid.every((value) => value)) {
                          provider.actionOnScoreValid(listSelectedScores);
                        }
                      },
                    ),
                  ],
                ),
              ),
            );
          }),
        );
      },
    );
  }

  bool checkScores(Map<String, int?> myMap) {
    return !myMap.values.any((value) => value == null);
  }

}
