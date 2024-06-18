import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/utils/common.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../widgets/button/custom_text_button.dart';

enum TrainingLayoutGallery {
  big,
  mid,
  small,
  trainingFault,
}

class TrainingLayout extends StatefulWidget {
  final String title;
  final int? layoutIndex;
  final String? buttonText;
  final TrainingLayoutGallery gallery;
  final Widget cardContent;
  final bool isBackgroundDark;
  final double? widthCard;
  final double? heigthCard;
  final Function()? onButtonPressed;

  const TrainingLayout({
    super.key,
    required this.title,
    this.buttonText,
    required this.cardContent,
    this.isBackgroundDark = true,
    this.widthCard,
    this.heigthCard,
    this.onButtonPressed,
    required this.gallery,
    this.layoutIndex,
  });

  @override
  State<TrainingLayout> createState() => _TrainingLayoutState();
}

class _TrainingLayoutState extends State<TrainingLayout> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;

    return Container(
      decoration: BoxDecoration(
        color: widget.isBackgroundDark
            ? ColorsPallete.blue80
            : ColorsPallete.white,
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 16, bottom: 32),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      widget.title,
                      style: textTheme.titleSmall!.copyWith(
                        color: !widget.isBackgroundDark
                            ? ColorsPallete.blue80
                            : ColorsPallete.white,
                        fontSize: 20,
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 24,
                  ),
                  SizedBox(
                    width: 114,
                    height: 35,
                    child: CustomTextButton(
                      foregroundColor: ColorsPallete.green60,
                      text: widget.buttonText ?? word.see,
                      textStyle: textTheme.bodyMedium!.copyWith(
                        color: ColorsPallete.green60,
                        fontWeight: FontWeight.w900,
                      ),
                      onPressed: () {
                        if (widget.onButtonPressed != null) {
                          widget.onButtonPressed!();
                        }
                      },
                      backgroundColor: !widget.isBackgroundDark
                          ? ColorsPallete.blue
                          : ColorsPallete.white,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 21,
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width,
              child: widget.cardContent,
            ),
          ],
        ),
      ),
    );
  }
}
