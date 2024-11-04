import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class SelectionTag extends StatelessWidget {
  final String text;
  final bool? isSelected;
  final void Function()? onTap;
  const SelectionTag({
    super.key,
    required this.text,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 55,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected! ? ColorsPallete.blue80 : ColorsPallete.gray,
          ),
          color: isSelected! ? ColorsPallete.gray : Colors.white,
        ),
        child: Center(
          child: Text(
            text,
            style: textTheme.displayMedium!.copyWith(
              fontWeight: FontWeight.bold,
              color: ColorsPallete.blue80,
            ),
          ),
        ),
      ),
    );
  }
}
