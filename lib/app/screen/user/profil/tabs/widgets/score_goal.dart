import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/user/provider/progression_provider.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/custom_tooltip.dart';
import 'package:inside_golf_mobile/app/widgets/tag/circle_text_tag.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:provider/provider.dart';

class ScoringGoal extends StatefulWidget {
  const ScoringGoal({super.key});

  @override
  State<ScoringGoal> createState() => _ScoringGoalState();
}

class _ScoringGoalState extends State<ScoringGoal> {
  int selectedIndex = -1;

  List<String> goalList = [
    "-72",
    "72",
    "80",
    "90",
    "100",
    "110",
    "CV",
  ];

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<ProgressionProvider>(
        builder: (context, progressionProvider, _) {
      selectedIndex = (progressionProvider.objectiveModel.id! - 1);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                word.scoringGoal,
                style: textTheme.titleSmall,
              ),
              CustomToolTip(
                message: progressionProvider.objectiveModel.comment!,
              )
            ],
          ),
          Text(
            word.scoringGoalDescription,
            style: textTheme.labelMedium!.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(
            height: 10,
          ),
          SizedBox(
            height: 42,
            width: double.maxFinite,
            child: ListView.builder(
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                itemCount: goalList.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    child: CircleTextTag(
                      text: goalList[index],
                      isSelected: selectedIndex == index,
                      onPressed: () {
                        progressionProvider.changeObjective(
                          id: selectedIndex + 1,
                          value: goalList[index],
                        );
                      },
                    ),
                  );
                }),
          )
        ],
      );
    });
  }
}
