import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_provider.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/index_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/tee_shot_switches.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../../utils/common.dart';
import '../../../widgets/button/custom_button.dart';
import 'expansion_tile_question.dart';

class TeeShotScreen extends StatelessWidget {
  final void Function()? onCallback;
  const TeeShotScreen({
    super.key,
    required this.onCallback,
  });

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    List<bool> switchValues = List.filled(14, false, growable: true);
    List<int> getSwitchValuesAsIntegers() => switchValues.map((value) => value ? 1 : 0).toList();
    return Consumer<TestingProvider>(
      builder: (context, provider, _) {
        return Container(
          color: ColorsPallete.blue80,
          child: Column(
            children: [
              ExpansionTileQuestion(provider.executedTest!.description, provider.executedTest!.subDescription),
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
                    backgroundColor: ColorsPallete.green60,
                    borderColor: Colors.transparent,
                    text: Text(
                      word.validateScore.toUpperCase(),
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    onPressed: () {
                      var scores = getSwitchValuesAsIntegers();
                      Map<String, int> selectedScores = {};
                      for (var i = 0; i < scores.length; i++) {
                        selectedScores["${word.ball} ${i + 1}"] = scores[i];
                      }
                      provider.actionOnScoreValid([selectedScores]).then((value) {
                        if (onCallback != null) {
                          onCallback!();
                        }
                      });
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
