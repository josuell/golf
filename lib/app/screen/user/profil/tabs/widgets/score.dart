import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:inside_golf_mobile/app/widgets/button/square_image_button.dart';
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
        const SizedBox(
          height: 12,
        ),
        SizedBox(
          height: 83,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            itemCount: 4,
            itemBuilder: (BuildContext context, int index) {
              return Container(
                margin: const EdgeInsets.only(right: 10),
                child: SquareImageButton(
                  text: "test",
                  isSelected: index == selectedNoteIndex,
                  onPressed: () {
                    setState(() {
                      selectedNoteIndex = index;
                    });
                  },
                  image: AppImageAssets.logo,
                ),
              );
            },
          ),
        )
      ],
    );
  }
}
