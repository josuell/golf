import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/models/plan/step_plan_model.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';

class Videos extends StatefulWidget {
  final UnderSubThemeModel videoData;
  final void Function() onSelected;
  
  const Videos({super.key, required this.videoData, required this.onSelected});

  @override
  State<Videos> createState() => _VideosState();
}

class _VideosState extends State<Videos> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: SizedBox(
            width: 104,
            height: 104,
            child: CustomCachedImage(
              imageUrl: widget.videoData.videoThumbnail,
              onErrorWidget: Image.asset(AppImageAssets.step),
            ),
          ),
        ),
        const SizedBox(
          width: 8,
        ),
        GestureDetector(
          onTap: widget.onSelected,
          child: Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.videoData.title,
                  style: textTheme.titleSmall,
                ),
                const SizedBox(
                  height: 8.5,
                ),
                Row(
                  children: [
                    SvgPicture.asset(
                      AppIconAssets.videoSvgIcon,
                      height: 40,
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    Text(
                        FormatStringUtils.formatDuration(
                            widget.videoData.videoDuration),
                        style: textTheme.labelLarge!
                            .copyWith(color: ColorsPallete.blue80))
                  ],
                )
              ],
            ),
          ),
        )
      ],
    );
  }
}
