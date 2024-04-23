import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class IconTextButton extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final bool? iconNearText;
  final Widget icon;
  final void Function() onPressed;
  const IconTextButton({
    super.key,
    required this.text,
    this.backgroundColor = ColorsPallete.green60,
    this.foregroundColor = Colors.white,
    required this.onPressed,
    required this.icon,
    this.iconNearText,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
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
          child: iconNearText == false
              ? iconOnStartButton(context)
              : iconNearTextRow(context)),
    );
  }

  Widget iconNearTextRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: icon,
        ),
        Text(
          text.toUpperCase(),
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.displayLarge!.copyWith(
                fontWeight: FontWeight.bold,
                color: foregroundColor,
              ),
        ),
      ],
    );
  }

  Widget iconOnStartButton(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceAround,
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
