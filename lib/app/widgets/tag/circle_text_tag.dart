import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class CircleTextTag extends StatelessWidget {
  final String text;
  final bool isSelected;
  final Function() onPressed;
  const CircleTextTag(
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
