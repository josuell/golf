import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';

class ScoreContainer extends StatefulWidget {
  const ScoreContainer({super.key});

  @override
  State<ScoreContainer> createState() => _ScoreContainerState();
}

class _ScoreContainerState extends State<ScoreContainer> {
  int selectedNoteIndex = -1;

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme theme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          word.scores,
          style: theme.titleSmall,
        ),
        const SizedBox(
          height: 10,
        ),
        Text(
          word.scoresDescription,
          style: theme.labelLarge!.copyWith(fontWeight: FontWeight.bold),
        ),
        Container(
          margin: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(4, (index) {
              return ScoreType(
                  text: "test",
                  isSelected: index == selectedNoteIndex,
                  onPressed: () {
                    setState(() {
                      selectedNoteIndex = index;
                    });
                  });
            }),
          ),
        )
      ],
    );
  }
}

class ScoreType extends StatelessWidget {
  final String text;
  final bool isSelected;
  final Widget? image;
  final Function() onPressed;
  const ScoreType(
      {super.key,
      required this.text,
      required this.isSelected,
      this.image,
      required this.onPressed});

  @override
  Widget build(BuildContext context) {
    TextTheme theme = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        height: 83,
        width: 83,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: ColorsPallete.grey10, width: 1),
            color: isSelected ? ColorsPallete.blue : Colors.transparent),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 53,
              width: 61,
              child: image ??
                  Image.asset(
                    AppImageAssets.logo,
                    fit: BoxFit.cover,
                  ),
            ),
            Text(
              text,
              style: theme.labelMedium!.copyWith(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal),
            )
          ],
        ),
      ),
    );
  }
}
