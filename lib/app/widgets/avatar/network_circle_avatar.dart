import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class NetworkCircleAvatar extends StatefulWidget {
  final bool? isActivate;
  final String? imageUrl;
  final Color? borderColor;
  final bool? fromUrl;
  final double? size;
  const NetworkCircleAvatar({
    super.key,
    this.isActivate = false,
    this.imageUrl,
    this.borderColor,
    this.fromUrl = true,
    this.size = 40,
  });

  @override
  State<NetworkCircleAvatar> createState() => _NetworkCircleAvatarState();
}

class _NetworkCircleAvatarState extends State<NetworkCircleAvatar> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.size ?? 40,
      width: widget.size ?? 40,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(
            (widget.size) ?? 40 * 5,
          ),
          border: Border.all(
            color: widget.borderColor != null
                ? widget.borderColor!
                : (widget.isActivate!
                    ? ColorsPallete.green60
                    : ColorsPallete.grey60),
            width: 2,
          )),
      child: ClipRRect(
          borderRadius: BorderRadius.circular(200),
          child: widget.imageUrl!.isNotEmpty
              ? CustomCachedImage(
                  imageUrl: widget.imageUrl!,
                  defaultImageErrorPath: AppImageAssets.photo,
                )
              : Image.asset(
                  AppImageAssets.photo,
                  fit: BoxFit.cover,
                )),
    );
  }
}
