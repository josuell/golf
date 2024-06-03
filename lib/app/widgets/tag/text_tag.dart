import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class TextTag extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Color? foregroundColor;
  const TextTag({
    super.key,
    required this.text,
    this.backgroundColor = ColorsPallete.orange90,
    this.foregroundColor = ColorsPallete.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 20,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: backgroundColor,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displaySmall!.copyWith(
                  color: foregroundColor,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
      ),
    );
  }
}
