import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class CustomCachedImage extends StatelessWidget {
  final String imageUrl;
  final Widget? onErrorWidget;
  final String? defaultImageErrorPath;
  final BoxFit? fit;
  const CustomCachedImage({
    super.key,
    required this.imageUrl,
    this.onErrorWidget,
    this.defaultImageErrorPath,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      fit: fit,
      // color: Colors.transparent,
      progressIndicatorBuilder: (context, url, progress) => Container(
        height: double.maxFinite,
        width: double.maxFinite,
        color: ColorsPallete.gray,
      ),
      errorWidget: (context, url, error) =>
          onErrorWidget ??
          Image.asset(
            defaultImageErrorPath ?? AppImageAssets.userDefaultAvatar,
            fit: fit,
            alignment: Alignment.center,
          ),
    );
  }
}
