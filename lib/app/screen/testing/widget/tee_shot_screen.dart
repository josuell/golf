import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_provider.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/index_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/tee_shot_switches.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../widgets/button/custom_button.dart';
import 'expansion_tile_question.dart';

class TeeShotScreen extends StatefulWidget {
  const TeeShotScreen({super.key});

  @override
  State<TeeShotScreen> createState() => _TeeShotScreenState();
}

class _TeeShotScreenState extends State<TeeShotScreen> {
  List<bool> switchValues = List.filled(14, false, growable: true);

  List<int> getSwitchValuesAsIntegers() =>
      switchValues.map((value) => value ? 1 : 0).toList();

  @override
  Widget build(BuildContext context) {
    return Consumer<TestingProvider>(
      builder: (BuildContext context, TestingProvider provider, Widget? child) {
        return Container(
          color: ColorsPallete.blue80,
          child: Column(
            children: [
              ExpansionTileQuestion(provider.executedTest!.description,
                  provider.executedTest!.subDescription),
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: IndexScreen(),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TeesShotSwitches(switchValues: switchValues),
              ),
              const Gap(9),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CustomButton(
                    backgroundColor: ColorsPallete.green80,
                    borderColor: Colors.transparent,
                    text: Text(
                      "Démarrer".toUpperCase(),
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    onPressed: () {
                      var scores =
                          getSwitchValuesAsIntegers(); // Assume this returns a list of integers
                      Map<String, int> selectedScores = {};
                      for (var i = 0; i < scores.length; i++) {
                        selectedScores["Balle ${i + 1}"] = scores[i];
                      }
                      provider.actionOnScoreValid([selectedScores]);
                      print("selectedScores $selectedScores");
                      print("scores $scores");
                    }),
              ),
              const Gap(8.5)
            ],
          ),
        );
      },
    );
  }
}
