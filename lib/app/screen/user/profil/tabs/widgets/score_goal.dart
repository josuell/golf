import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/custom_tooltip.dart';
import 'package:inside_golf_mobile/app/widgets/tag/circle_text_tag.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class ScoringGoal extends StatefulWidget {
  const ScoringGoal({super.key});

  @override
  State<ScoringGoal> createState() => _ScoringGoalState();
}

class _ScoringGoalState extends State<ScoringGoal> {
  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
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
            const CustomToolTip(
              message: "test tool tip",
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
              itemCount: 5,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  child: CircleTextTag(
                    text: "00",
                    isSelected: selectedIndex == index,
                    onPressed: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                  ),
                );
              }),
        )
      ],
    );
  }
}
