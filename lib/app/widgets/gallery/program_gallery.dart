import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class ProgramGallery extends StatefulWidget {
  final String imageUrl;
  final bool? isLocked;
  final String title;
  final List<String>? infoList;
  final bool? showInfo;
  final double? width;
  final double? height;
  final void Function()? showInfoOnClicked;

  const ProgramGallery({
    super.key,
    required this.imageUrl,
    this.isLocked,
    required this.title,
    this.infoList,
    this.showInfo = false,
    this.showInfoOnClicked,
    this.width = 310,
    this.height = 252,
  });

  @override
  State<ProgramGallery> createState() => _ProgramGalleryState();
}

class _ProgramGalleryState extends State<ProgramGallery> {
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
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomCachedImage(
              imageUrl: widget.imageUrl,
              defaultImageErrorPath: AppImageAssets.golf,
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
            child: SvgPicture.asset(
              AppIconAssets.lockBadgeIcon,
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
                                  return Text(
                                    "·\t\t ${widget.infoList![index]}",
                                    style: textTheme.displayMedium!.copyWith(
                                      color: ColorsPallete.white,
                                      fontWeight: FontWeight.bold,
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
                  Text(
                    widget.title,
                    textAlign: TextAlign.center,
                    style: textTheme.titleLarge?.copyWith(
                      color: ColorsPallete.white,
                      shadows: const [
                        Shadow(
                          offset: Offset(10.0, 10.0),
                          blurRadius: 3.0,
                          color: ColorsPallete.blue80,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 8.0,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: CustomTextButton(
                          text: word.explore,
                          onPressed: () {},
                          backgroundColor: ColorsPallete.green60,
                          foregroundColor: ColorsPallete.white,
                        ),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Expanded(
                        child: IconTextButton(
                          icon: SvgPicture.asset(
                            "assets/icons/eye_icon.svg",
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
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
