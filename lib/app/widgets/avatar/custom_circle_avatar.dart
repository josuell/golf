import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class CustomCircleAvatar extends StatelessWidget {
  final bool? isActivate;
  final String? imageUrl;
  final Color? borderColor;
  final bool? fromUrl;
  const CustomCircleAvatar(
      {super.key,
      this.isActivate = false,
      this.imageUrl,
      this.borderColor,
      this.fromUrl = false});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
        child: fromUrl == false
            ? CircleAvatar(
                backgroundImage: AssetImage(imageUrl!),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(
                      color: borderColor != null
                          ? borderColor!
                          : (isActivate!
                              ? ColorsPallete.green60
                              : ColorsPallete.grey60),
                      width: 2,
                    ),
                  ),
                ),
              )
            : CircleAvatar(
                backgroundImage: NetworkImage(imageUrl!),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(
                      color: borderColor != null
                          ? borderColor!
                          : (isActivate!
                              ? ColorsPallete.green60
                              : ColorsPallete.grey60),
                      width: 2,
                    ),
                  ),
                ),
              ));
  }
}
