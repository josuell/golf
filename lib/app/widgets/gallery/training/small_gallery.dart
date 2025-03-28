import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/subscription/subscription_screen.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/locked_widget.dart';
import 'package:inside_golf_mobile/app/widgets/shimmer/background_shimmer.dart';
import 'package:inside_golf_mobile/app/widgets/tag/text_tag.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SmallGallery extends StatelessWidget {
  final String title;
  final String imageUrl;
  final int? index;
  final bool? showBadge;
  final String? badgeText;
  final Color? badgeColor;
  final double? width;
  final double? height;
  final bool? isLoading;
  final Function()? onTap;
  final Widget? tag;
  final bool? isLocked;
  const SmallGallery({
    super.key,
    this.width = 155,
    this.height = 207,
    required this.title,
    required this.imageUrl,
    this.index,
    this.showBadge = false,
    this.badgeText,
    this.badgeColor = ColorsPallete.orange90,
    this.isLoading = false,
    this.onTap,
    this.tag,
    this.isLocked = false,
  });

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        clipBehavior: Clip.antiAlias,
        margin: const EdgeInsets.only(left: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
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
                        defaultImageErrorPath: AppImageAssets.swing,
                      )
                    : const SizedBox.expand(),
              ),
            ),
            Visibility(
              visible: isLocked!,
              child: Positioned.fill(
                child: LockedWidget(
                  borderRadius: BorderRadius.circular(24),
                  onLockedClicked: () {
                    pushWithoutNavBar(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const SubscriptionScreen(
                          showReturnButton: true,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            Visibility(
              visible: index != null,
              child: Positioned(
                bottom: -20,
                left: -10,
                child: Skeletonizer(
                  enabled: isLoading!,
                  child: Skeleton.ignore(
                    child: Text(
                      index.toString(),
                      style: textTheme.titleLarge!.copyWith(
                        fontSize: 136,
                        color: ColorsPallete.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              right: 0,
              left: 0,
              bottom: 0,
              top: height! / 1.5,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    end: Alignment.bottomCenter,
                    begin: Alignment.topCenter,
                    colors: [
                      Colors.transparent,
                      ColorsPallete.blue80.withOpacity(0.5),
                    ],
                  ),
                ),
              ),
            ),
            Visibility(
              visible: showBadge!,
              child: Positioned(
                right: 14,
                top: 9,
                child: Skeletonizer(
                  child: Skeleton.ignore(
                    child: TextTag(
                      text: badgeText ?? word.free,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 16,
              right: 16,
              left: 16,
              child: Skeletonizer(
                enabled: isLoading!,
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: textTheme.titleSmall!.copyWith(
                    fontSize: 20,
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
            ),
            Positioned.fill(
              child: tag ?? Container(),
            ),
          ],
        ),
      ),
    );
  }
}
