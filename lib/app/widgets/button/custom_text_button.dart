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

  const CustomTextButton({
    super.key,
    required this.text,
    this.backgroundColor = ColorsPallete.green60,
    this.foregroundColor = Colors.white,
    required this.onPressed,
    this.height = 48,
    this.textStyle,
    this.isUpperCase = true,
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
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        child: Center(
          child: Text(
            isUpperCase! ? text.toUpperCase() : text,
            textAlign: TextAlign.center,
            style: (textStyle ?? Theme.of(context).textTheme.displayLarge!)
                .copyWith(
              fontWeight: FontWeight.bold,
              color: foregroundColor,
            ),
          ),
        ),
      ),
    );
  }
}
