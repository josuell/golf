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
  final TextStyle? textStyle;
  final TextOverflow? overflow;
  final EdgeInsets? padding;
  final MainAxisAlignment? alignment;
  final bool? softWrap;
  final FontWeight? fontWeight;
  final bool? isRounded;
  final bool? isWidthExpanded;
  final double? iconSpacer;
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
    this.iconSpacer = 5,
    this.textAlign = TextAlign.center,
    this.textStyle,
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
      child: TextButton(
          onPressed: () => onPressed(),
          style: TextButton.styleFrom(
            elevation: 0,
            backgroundColor: backgroundColor,
            padding: padding ??
                const EdgeInsets.symmetric(horizontal: 15, vertical: 0),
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
          padding: padding ?? const EdgeInsets.symmetric(horizontal: 8,),
          child: SizedBox(
            height: iconHeight ?? 24,
            child: icon,
          ),
        ),
        SizedBox(
          width: iconSpacer,
        ),
        Text(
          overflow: overflow,
          softWrap: softWrap,
          isUpperCase! ? text.toUpperCase() : text,
          textAlign: textAlign,
          style:
              (textStyle ?? Theme.of(context).textTheme.displayLarge!).copyWith(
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
          child: icon,
        ),
        SizedBox(
          width: iconSpacer,
        ),
        Expanded(
          child: Text(
            isUpperCase! ? text.toUpperCase() : text,
            overflow: overflow,
            softWrap: softWrap,
            textAlign: TextAlign.center,
            style: (textStyle ?? Theme.of(context).textTheme.displayLarge!)
                .copyWith(
              fontWeight: fontWeight ?? FontWeight.bold,
              color: foregroundColor,
            ),
          ),
        ),
      ],
    );
  }
}
