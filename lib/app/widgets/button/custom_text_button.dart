import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class CustomTextButton extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final void Function() onPressed;
  final double? height;
  final TextStyle? textStyle;
  final bool? isUpperCase;
  final Color? tertiaryBorderColor;

  const CustomTextButton({
    super.key,
    required this.text,
    this.backgroundColor = ColorsPallete.green60,
    this.foregroundColor = Colors.white,
    required this.onPressed,
    this.height = 48,
    this.textStyle,
    this.isUpperCase = true,
    this.tertiaryBorderColor = Colors.transparent,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.maxFinite,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25), side: BorderSide(color: tertiaryBorderColor!, width: 2)),
        ),
        child: Center(
          child: Text(
            isUpperCase! ? text.toUpperCase() : text,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: (textStyle ?? Theme.of(context).textTheme.displayLarge!).copyWith(
              fontWeight: FontWeight.bold,
              color: foregroundColor,
            ),
          ),
        ),
      ),
    );
  }
}
