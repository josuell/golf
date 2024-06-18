import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';

class CustomBackButton extends StatelessWidget {
  final bool? isWhite;
  final void Function() onPressed;
  const CustomBackButton({
    super.key,
    this.isWhite = false,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onPressed();
      },
      child: SvgPicture.asset(
        isWhite == true
            ? AppIconAssets.backButtonWhite
            : AppIconAssets.backButton,
        height: 38,
        width: 38,
        fit: BoxFit.cover,
      ),
    );
  }
}
