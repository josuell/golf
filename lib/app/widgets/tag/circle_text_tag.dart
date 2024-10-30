import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class CircleTextTag extends StatelessWidget {
  final String text;
  final bool isSelected;
  final Function() onPressed;
  const CircleTextTag({super.key, required this.text, required this.isSelected, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    TextTheme theme = Theme.of(context).textTheme;
    return GestureDetector(
        onTap: onPressed,
        child: CircleAvatar(
          maxRadius: 19.4,
          backgroundColor: isSelected ? ColorsPallete.blue30 : ColorsPallete.gray,
          child: Center(child: Text(text,
          style: theme.labelLarge!
                  .copyWith(color: isSelected ? Colors.white : ColorsPallete.gray60, fontWeight: FontWeight.bold),)),
        )
        // Container(
        //   width: MediaQuery.of(context).size.width/10,
        //   height: MediaQuery.of(context).size.width/10,
        //   decoration: BoxDecoration(
        //       borderRadius: BorderRadius.circular(42), color: isSelected ? ColorsPallete.blue30 : ColorsPallete.gray),
        //   child: Center(
        //     child: Text(text,
        //         style: theme.labelLarge!
        //             .copyWith(color: isSelected ? Colors.white : ColorsPallete.gray60, fontWeight: FontWeight.bold)),
        //   ),
        // )
    );
  }
}
