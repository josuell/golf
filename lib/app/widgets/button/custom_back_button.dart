import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class CustomBackButton extends StatelessWidget {
  final bool? isTransparent;
  const CustomBackButton({super.key, this.isTransparent = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
      },
      child: SvgPicture.asset(
        AppIconAssets.backButton,
        height: 38,
        width: 38,
        fit: BoxFit.cover,
      ),
    );
  }
}
