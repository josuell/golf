import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';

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
    TextTheme theme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              word.scoringGoal,
              style: theme.titleSmall,
            ),
            IconButton(
                onPressed: () {},
                icon: Container(
                  height: 24,
                  width: 24,
                  decoration: BoxDecoration(
                      border: Border.all(color: ColorsPallete.blue80, width: 2),
                      borderRadius: BorderRadius.circular(20)),
                  child: const Center(
                      child: Icon(
                    Icons.question_mark,
                    size: 13,
                    color: ColorsPallete.blue80,
                  )),
                ))
          ],
        ),
        Text(
          word.scoringGoalDescription,
          style: theme.labelMedium!.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(
          height: 10,
        ),
        SizedBox(
          height: 42,
          width: double.maxFinite,
          child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 5,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  child: ScoreGoal(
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

class ScoreGoal extends StatelessWidget {
  final String text;
  final bool isSelected;
  final Function() onPressed;
  const ScoreGoal(
      {super.key,
      required this.text,
      required this.isSelected,
      required this.onPressed});

  @override
  Widget build(BuildContext context) {
    TextTheme theme = Theme.of(context).textTheme;
    return GestureDetector(
        onTap: onPressed,
        child: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(42),
              color: isSelected ? ColorsPallete.blue30 : ColorsPallete.grey),
          child: Center(
            child: Text(text,
                style: theme.labelLarge!.copyWith(
                    color: isSelected ? Colors.white : ColorsPallete.grey60,
                    fontWeight: FontWeight.bold)),
          ),
        ));
  }
}
