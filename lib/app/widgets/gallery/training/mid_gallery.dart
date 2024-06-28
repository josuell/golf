import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/shimmer/background_shimmer.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:skeletonizer/skeletonizer.dart';

class MidGallery extends StatelessWidget {
  final double? width;
  final double? height;
  final String title;
  final String imageUrl;
  final bool? isLoading;
  final Function()? onTap;
  const MidGallery({
    super.key,
    this.width = 314,
    this.height = 119,
    required this.title,
    required this.imageUrl,
    this.isLoading = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        clipBehavior: Clip.antiAlias,
        margin: const EdgeInsets.only(left: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(29),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned.fill(
              child: BackgroundShimmer(
                isLoading: isLoading,
                child: imageUrl.isNotEmpty
                    ? CustomCachedImage(
                        imageUrl: imageUrl,
                        defaultImageErrorPath: AppImageAssets.golfBall,
                      )
                    : const SizedBox.expand(),
              ),
            ),
            Skeletonizer(
              enabled: isLoading!,
              child: Text(
                title,
                style: textTheme.titleLarge!.copyWith(
                  color: ColorsPallete.white,
                  shadows: [
                    Shadow(
                      offset: const Offset(0, 2),
                      blurRadius: 15,
                      color: ColorsPallete.blue80.withOpacity(0.5),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
