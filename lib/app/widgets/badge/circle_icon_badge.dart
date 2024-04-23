import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';

class CircleIconBadge extends StatelessWidget {
  final double? size;
  final String? icon;
  final Color? backgroundColor;
  final Color? foregroundColor;
  const CircleIconBadge({
    super.key,
    this.size = 32,
    this.icon,
    this.backgroundColor = Colors.white,
    this.foregroundColor = ColorsPallete.green60,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: backgroundColor,
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Image.asset(
          icon ?? AppIconAssets.lockIcon,
          color: foregroundColor,
        ),
      ),
    );
  }
}
