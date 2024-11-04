import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widgets/avatar/network_circle_avatar.dart';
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
        color: backgroundColor,
        margin: const EdgeInsets.only(
          left: 16,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Skeletonizer(
              enabled: isLoading!,
              child: NetworkCircleAvatar(
                size: size,
                borderColor: Colors.transparent,
                imageUrl: imageUrl,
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
