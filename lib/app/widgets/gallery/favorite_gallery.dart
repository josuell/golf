import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/duration_text.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:inside_golf_mobile/utils/video_utils.dart';

class FavoriteGallery extends StatefulWidget {
  final String imageUrl;
  final String videoUrl;
  final bool? isFavorite;
  final DateTime createdDate;
  final int? duration;
  final double? height;
  final double? width;
  final VideoModel? videoModel;
  final bool? showCheckbox;
  final bool? isChecked;
  final void Function(bool isChecked)? onChange;

  const FavoriteGallery({
    super.key,
    required this.imageUrl,
    this.isFavorite = true,
    required this.createdDate,
    this.duration = 0,
    this.height = 215,
    this.width = 171,
    this.showCheckbox = false,
    this.onChange,
    required this.videoUrl,
    this.videoModel,
    this.isChecked = false,
  });

  @override
  State<FavoriteGallery> createState() => _FavoriteGalleryState();
}

class _FavoriteGalleryState extends State<FavoriteGallery> {
  bool isChecked = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height,
      width: widget.width,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomCachedImage(imageUrl: widget.imageUrl),
          ),
          // Positioned(
          //   top: 8,
          //   left: 8,
          //   child: SvgPicture.asset(
          //     AppIconAssets.downloadIcon,
          //     height: 25,
          //   ),
          // ),
          Positioned(
            left: 8,
            right: 8,
            bottom: 12,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  FormatStringUtils.favoriteDateTimeFormat(
                    widget.createdDate,
                    Localizations.localeOf(context),
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.displayMedium!.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(
                  height: 8,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SvgPicture.asset(
                      AppIconAssets.browserIcon,
                      height: 15,
                      width: 17,
                      fit: BoxFit.cover,
                      color: Colors.white,
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    DurationText(
                      duration: widget.duration!,
                      color: Colors.white,
                      showMinuteLabel: false,
                    ),
                  ],
                )
              ],
            ),
          ),
          Positioned.fill(
            child: Center(
              child: IconButton(
                icon: const Icon(
                  FontAwesomeIcons.play,
                  color: Colors.white,
                  size: 65,
                ),
                onPressed: () {
                  VideoUtils.displayVideo(
                    context: context,
                    videoUrl: widget.videoUrl,
                    defaultImageUrl: widget.imageUrl,
                    videoModel: widget.videoModel,
                  );
                },
              ),
            ),
          ),
          widget.showCheckbox!
              ? Positioned.fill(
                  child: AnimatedOpacity(
                    opacity: widget.showCheckbox! ? 1 : 0,
                    duration: const Duration(milliseconds: 30),
                    child: Container(
                      width: double.maxFinite,
                      height: double.maxFinite,
                      color: ColorsPallete.gray20.withOpacity(.7),
                    ),
                  ),
                )
              : Container(),
          Positioned(
            top: 8,
            right: 8,
            child: widget.showCheckbox!
                ? Container(
                    clipBehavior: Clip.antiAlias,
                    width: 33,
                    height: 33,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: Colors.white,
                    ),
                    child: Transform.scale(
                      scale: 1.5,
                      child: Checkbox(
                        value: widget.isChecked,
                        activeColor: ColorsPallete.blue80,
                        tristate: true,
                        fillColor: const WidgetStatePropertyAll(
                          ColorsPallete.gray20,
                        ),
                        checkColor: Colors.white,
                        side: BorderSide.none,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                        onChanged: (value) {
                          setState(() {
                            isChecked = value ?? false;
                          });
                          if (widget.onChange != null) {
                            widget.onChange!(isChecked);
                          }
                        },
                      ),
                    ),
                  )
                : SvgPicture.asset(
                    AppIconAssets.starIcon,
                    height: 25,
                  ),
          ),
        ],
      ),
    );
  }
}
