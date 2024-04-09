import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';

class CustomTextButton extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final void Function() onPressed;
  const CustomTextButton({
    super.key,
    required this.text,
    this.backgroundColor = AppColors.green60,
    this.foregroundColor = Colors.white,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      width: double.maxFinite,
      child: TextButton(
        onPressed: () => onPressed(),
        style: TextButton.styleFrom(
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        child: Text(
          text.toUpperCase(),
          style: Theme.of(context).textTheme.displayLarge!.copyWith(
                fontWeight: FontWeight.bold,
                color: foregroundColor,
              ),
        ),
      ),
    );
  }
}
