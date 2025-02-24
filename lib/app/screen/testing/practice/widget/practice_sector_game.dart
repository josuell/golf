import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class PracticeSectorGame extends StatelessWidget {
  final String title;
  final Widget image;
  final String value;
  final Color? color;
  final int maxLineTitle;
  final Color? indicatorColors;
  final TextStyle? titleStyle;

  const PracticeSectorGame(
      {super.key,
        this.maxLineTitle = 2,
      required this.title,
      required this.value,
      this.color = ColorsPallete.orange60,
      required this.image,
      this.titleStyle,
      this.indicatorColors});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        image,
        const SizedBox(
          height: 10,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            title,
            maxLines: maxLineTitle,
            textAlign: TextAlign.center,
            style: titleStyle ?? textTheme.titleSmall!.copyWith(fontSize: 20, color: color),
          ),
        ),
        const SizedBox(
          height: 16,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (indicatorColors != null)
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(color: indicatorColors, shape: BoxShape.circle),
                ),
              ),
            Expanded(
              child: Text(
                value,
                textAlign: TextAlign.center,
                style: textTheme.titleLarge!.copyWith(fontSize: 28, color: color),
              ),
            ),
            Expanded(
              child: Text(
                value,
                textAlign: TextAlign.center,
                style: textTheme.titleLarge!.copyWith(fontSize: 28, color: color),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
