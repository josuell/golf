import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';

class CustomCircleAvatar extends StatelessWidget {
  final Widget? image;
  final double? width;
  final double? height;
  final Color? borderColor;
  final EdgeInsetsGeometry? padding;
  const CustomCircleAvatar(
      {super.key,
      this.image,
      this.width,
      this.height,
      this.padding,
      this.borderColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? 37,
      height: height ?? 37,
      padding: padding ?? const EdgeInsets.all(0),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        border: Border.all(
          width: 2,
          color: borderColor ?? AppColors.grey60,
        ),
      ),
      child: image ??
          Image.asset(
            AppImageAssets.background,
            fit: BoxFit.fill,
          ),
    );
  }
}
