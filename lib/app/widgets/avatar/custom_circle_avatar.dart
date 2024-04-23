import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class CustomCircleAvatar extends StatelessWidget {
  final bool? isActivate;
  final String? imageUrl;
  const CustomCircleAvatar({
    super.key,
    this.isActivate,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      child: CircleAvatar(
        backgroundImage: AssetImage(imageUrl!),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            border: Border.all(
              color: isActivate! ? ColorsPallete.green60 : ColorsPallete.grey60,
              width: 2,
            ),
          ),
        ),
      ),
    );
  }
}
