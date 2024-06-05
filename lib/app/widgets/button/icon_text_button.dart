import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class IconTextButton extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;
  final bool? isExpanded;
  final Widget icon;
  final void Function() onPressed;
  final double? height;
  final double? width;
  final double? iconHeight;
  final bool? isUpperCase;
  final TextAlign? textAlign;
  final TextStyle? style;
  final TextOverflow? overflow;
  final EdgeInsets? padding;
  final MainAxisAlignment? alignment;
  final bool? softWrap;
  final FontWeight? fontWeight;
  final bool? isRounded;
  final bool? isWidthExpanded;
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
    this.style,
    this.overflow,
    this.padding,
    this.alignment,
    this.width,
    this.softWrap = true,
    this.fontWeight = FontWeight.bold,
    this.isRounded = true,
    this.isWidthExpanded = true,
    this.borderColor = Colors.transparent,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? 48,
      width: width ?? (isWidthExpanded == true ? double.maxFinite : null),
      child: ElevatedButton(
          onPressed: () => onPressed(),
          style: ElevatedButton.styleFrom(
            elevation: 0,
            backgroundColor: backgroundColor,
            padding: padding ?? const EdgeInsets.symmetric(horizontal: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                isRounded == true ? 25 : 0,
              ),
              side: BorderSide(color: borderColor!, width: 1),
            ),
          ),
          child: isExpanded!
              ? buttonExpanded(context)
              : buttonUnexpanded(context)),
    );
  }

  Widget buttonUnexpanded(BuildContext context) {
    return Row(
      mainAxisAlignment: alignment ?? MainAxisAlignment.center,
      children: [
        Padding(
          padding: padding ?? const EdgeInsets.symmetric(horizontal: 8),
          child: SizedBox(
            height: iconHeight ?? 24,
            width: iconHeight ?? 24,
            child: icon,
          ),
        ),
        const SizedBox(
          width: 5,
        ),
        Text(
          overflow: overflow,
          softWrap: softWrap,
          isUpperCase! ? text.toUpperCase() : text,
          textAlign: textAlign,
          style: (style ?? Theme.of(context).textTheme.displayLarge!).copyWith(
            fontWeight: fontWeight ?? FontWeight.bold,
            color: foregroundColor,
          ),
        ),
      ],
    );
  }

  Widget buttonExpanded(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: alignment ?? MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          height: iconHeight ?? 24,
          width: iconHeight ?? 24,
          child: icon,
        ),
        const SizedBox(
          width: 5,
        ),
        Expanded(
          child: Text(
            overflow: overflow,
            softWrap: softWrap,
            isUpperCase! ? text.toUpperCase() : text,
            textAlign: TextAlign.center,
            style:
                (style ?? Theme.of(context).textTheme.displayLarge!).copyWith(
              fontWeight: fontWeight ?? FontWeight.bold,
              color: foregroundColor,
            ),
          ),
        ),
      ],
    );
  }
}
