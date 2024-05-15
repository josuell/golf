import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/widgets/shader/custom_shader.dart';

class CustomCachedImage extends StatelessWidget {
  final String imageUrl;
  final Widget? onErrorWidget;
  final String? defaultImageErrorPath;
  const CustomCachedImage({
    super.key,
    required this.imageUrl,
    this.onErrorWidget,
    this.defaultImageErrorPath,
  });

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      fit: BoxFit.cover,
      progressIndicatorBuilder: (context, message, progress) {
        return const CustomShader();
      },
      errorWidget: (context, url, error) =>
          onErrorWidget ??
          Image.asset(
            defaultImageErrorPath ?? AppImageAssets.userDefaultAvatar,
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
    );
  }
}
