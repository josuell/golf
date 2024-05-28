import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/shimmer/background_shimmer.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:skeletonizer/skeletonizer.dart';

class BigGallery extends StatefulWidget {
  final String imageUrl;
  final bool? isLocked;
  final String title;
  final List<String>? infoList;
  final bool? showInfo;
  final double? width;
  final double? height;
  final bool? isLoading;
  final void Function()? showInfoOnClicked;
  final void Function()? onExplore;

  const BigGallery({
    super.key,
    required this.imageUrl,
    this.isLocked,
    required this.title,
    this.infoList,
    this.showInfo = false,
    this.showInfoOnClicked,
    this.width = 310,
    this.height = 252,
    this.onExplore,
    this.isLoading = false,
  });

  @override
  State<BigGallery> createState() => _BigGalleryState();
}

class _BigGalleryState extends State<BigGallery> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;
    return Container(
      clipBehavior: Clip.antiAlias,
      width: widget.width,
      height: widget.height,
      margin: const EdgeInsets.only(left: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: ColorsPallete.blue80,
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: BackgroundShimmer(
              isLoading: widget.isLoading!,
              child: widget.imageUrl.isNotEmpty
                  ? CustomCachedImage(
                      imageUrl: widget.imageUrl,
                      defaultImageErrorPath: AppImageAssets.golf,
                    )
                  : Image.asset(
                      AppImageAssets.golf,
                      fit: BoxFit.cover,
                    ),
            ),
          ),
          Positioned.fill(
            child: AnimatedOpacity(
              opacity: widget.showInfo! ? 1 : 0,
              duration: const Duration(milliseconds: 200),
              child: Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: ColorsPallete.blue80.withOpacity(0.8),
                ),
              ),
            ),
          ),
          Positioned(
            top: 16,
            right: 16,
            child: Skeletonizer(
              enabled: widget.isLoading!,
              child: Skeleton.ignore(
                child: SvgPicture.asset(
                  AppIconAssets.lockBadgeIcon,
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Visibility(
                    visible: widget.showInfo!,
                    child: Expanded(
                      child: Container(
                        width: double.maxFinite,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: widget.infoList != null &&
                                  widget.infoList!.isNotEmpty
                              ? List.generate(widget.infoList!.length, (index) {
                                  return Container(
                                    margin: const EdgeInsets.only(bottom: 16),
                                    child: Text(
                                      "·\t\t ${widget.infoList![index]}",
                                      style: textTheme.displayMedium!.copyWith(
                                        color: ColorsPallete.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  );
                                })
                              : [
                                  Text(
                                    "·\t\t Aucune description",
                                    style: textTheme.displayMedium!.copyWith(
                                      color: ColorsPallete.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                        ),
                      ),
                    ),
                  ),
                  Skeletonizer(
                    enabled: widget.isLoading!,
                    child: Text(
                      widget.title,
                      textAlign: TextAlign.center,
                      style: textTheme.titleLarge?.copyWith(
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
                  const SizedBox(
                    height: 8.0,
                  ),
                  Skeletonizer(
                    enabled: widget.isLoading!,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: CustomTextButton(
                            text: word.explore,
                            onPressed: () {
                              if (widget.onExplore != null) {
                                widget.onExplore!();
                              }
                            },
                            backgroundColor: ColorsPallete.green60,
                            foregroundColor: ColorsPallete.white,
                          ),
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                        Expanded(
                          child: IconTextButton(
                            icon: Image.asset(
                              widget.showInfo!
                                  ? AppIconAssets.eyeSlashIcon
                                  : AppIconAssets.eyeIcon,
                            ),
                            isExpanded: false,
                            softWrap: false,
                            text: word.infos,
                            onPressed: () {
                              if (widget.showInfoOnClicked != null) {
                                widget.showInfoOnClicked!();
                              }
                            },
                            backgroundColor: ColorsPallete.white,
                            foregroundColor: ColorsPallete.grey100,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
