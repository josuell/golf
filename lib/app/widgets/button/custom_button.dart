import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class CustomButton extends StatelessWidget {
  final Widget text;
  final Color? backgroundColor;
  final Color? borderColor;
  final void Function() onPressed;
  final double? height;
  final double? radius;
  const CustomButton({
    super.key,
    required this.text,
    this.backgroundColor = Colors.transparent,
    this.borderColor = ColorsPallete.grey20,
    required this.onPressed,
    this.height = 48,
    this.radius = 16,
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
            side: BorderSide(color: borderColor!, width: 1),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius!),
            ),
          ),
          child: text),
    );
  }
}
