import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';

class CustomBackButton extends StatelessWidget {
  final bool? isWhite;
  const CustomBackButton({super.key, this.isWhite = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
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
