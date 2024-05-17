import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class IconTextButton extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final bool? isExpanded;
  final Widget icon;
  final void Function() onPressed;
  final double? height;
  final double? iconHeight;
  final bool? isUpperCase;
  final TextAlign? textAlign;
  const IconTextButton({
    super.key,
    required this.text,
    this.backgroundColor = ColorsPallete.green60,
    this.foregroundColor = Colors.white,
    required this.onPressed,
    required this.icon,
    this.isExpanded = true,
    this.height = 48,
    this.iconHeight = 24,
    this.isUpperCase = true,
    this.textAlign = TextAlign.center,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? 48,
      width: double.maxFinite,
      child: ElevatedButton(
          onPressed: () => onPressed(),
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
          ),
          child: isExpanded!
              ? buttonExpanded(context)
              : buttonUnexpanded(context)),
    );
  }

  Widget buttonUnexpanded(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: SizedBox(
            height: iconHeight ?? 24,
            width: iconHeight ?? 24,
            child: icon,
          ),
        ),
        Text(
          isUpperCase! ? text.toUpperCase() : text,
          textAlign: textAlign,
          style: Theme.of(context).textTheme.displayLarge!.copyWith(
                fontWeight: FontWeight.bold,
                color: foregroundColor,
              ),
        ),
      ],
    );
  }

  Widget buttonExpanded(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          height: 24,
          width: 24,
          child: icon,
        ),
        Expanded(
          child: Text(
            text.toUpperCase(),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displayLarge!.copyWith(
                  fontWeight: FontWeight.bold,
                  color: foregroundColor,
                ),
          ),
        ),
      ],
    );
  }
}
