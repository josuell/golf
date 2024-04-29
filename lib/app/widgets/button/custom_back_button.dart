import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class CustomBackButton extends StatelessWidget {
  const CustomBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
      },
      child: Container(
        width: 38,
        height: 38,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(36),
            border: Border.all(color: ColorsPallete.blue80, width: 2)),
        child: const Icon(
          FontAwesomeIcons.chevronLeft,
          color: ColorsPallete.blue80,
          size: 20,
        ),
      ),
    );
  }
}
