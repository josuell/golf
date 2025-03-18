import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/theme/color_pallete.dart';
import '../../constants/app_icon_assets.dart';
import 'custom_cached_image.dart';

class LockedWidget extends StatelessWidget {
  final bool? isLocal;
  final String? defaultImageUrl;
  final double? lockIconSize;
  final void Function()? onLockedClicked;
  final BorderRadiusGeometry? borderRadius;
  const LockedWidget({
    super.key,
    this.isLocal = false,
    this.defaultImageUrl = "",
    this.lockIconSize = 65,
    this.onLockedClicked,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onLockedClicked,
      child: Stack(
        fit: StackFit.expand,
        children: [
          defaultImageUrl!.isNotEmpty
              ? ClipRRect(
                  borderRadius: borderRadius ?? BorderRadius.circular(16),
                  child: isLocal!
                      ? Image.file(
                          File(defaultImageUrl!),
                          fit: BoxFit.cover,
                        )
                      : CustomCachedImage(
                          imageUrl: defaultImageUrl!,
                        ),
                )
              : Container(),
          Container(
            decoration: BoxDecoration(
              borderRadius: borderRadius ?? BorderRadius.circular(16),
              color: ColorsPallete.blue80.withOpacity(.6),
            ),
          ),
          Positioned.fill(
            child: Center(
              child: SvgPicture.asset(
                AppIconAssets.lockIcon2,
                width: lockIconSize,
                height: lockIconSize,
              ),
            ),
          )
        ],
      ),
    );
  }
}
