import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:skeletonizer/skeletonizer.dart';

class TrainingFautesGallery extends StatelessWidget {
  final double? size;
  final String labelText;
  final String imageUrl;
  final Color? backgroundColor;
  final bool? isDarker;
  final bool? isLoading;
  final Function()? onTap;
  const TrainingFautesGallery({
    super.key,
    this.size = 114,
    required this.imageUrl,
    this.backgroundColor = ColorsPallete.blue80,
    required this.labelText,
    this.isDarker = true,
    this.isLoading = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(
          left: 16,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Skeletonizer(
              enabled: isLoading!,
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: backgroundColor,
                ),
                padding: const EdgeInsets.all(15),
                // child: SvgPicture.network(
                //   imageUrl,
                //   placeholderBuilder: (context) => SvgPicture.asset(
                //     AppImageAssets.trainingFauteSilohette,
                //   ),
                // ),
                child: CustomCachedImage(
                  imageUrl: imageUrl,
                  defaultImageErrorPath: AppImageAssets.trainingFauteSilohette,
                ),
              ),
            ),
            Skeletonizer(
              enabled: isLoading!,
              child: Text(
                labelText,
                softWrap: false,
                textAlign: TextAlign.center,
                style: textTheme.displayMedium!.copyWith(
                  color: isDarker! ? ColorsPallete.white : ColorsPallete.blue80,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
