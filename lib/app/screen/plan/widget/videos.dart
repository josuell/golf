import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/models/plan/add/step_plan_model.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_details_preview.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:inside_golf_mobile/utils/video_utils.dart';

class Videos extends StatefulWidget {
  final UnderSubThemeModel videoData;

  const Videos({
    super.key,
    required this.videoData,
  });

  @override
  State<Videos> createState() => _VideosState();
}

class _VideosState extends State<Videos> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        SizedBox(
          width: 120,
          height: 120,
          child: VideoDetailsPreview(
            defaultImageUrl: widget.videoData.videoThumbnail!,
            //isLocked: !widget.videoData.isEnabled!,
            isLocked: false,
            onThumbnailClicked: () {
              VideoUtils.displayVideo(
                context: context,
                videoUrl: widget.videoData.videoUrl!,
                defaultImageUrl: widget.videoData.videoThumbnail!,
                format: BetterPlayerVideoFormat.hls,
              );
            },
          ),
        ),
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(left: 16),
            height: double.maxFinite,
            width: double.maxFinite,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.videoData.title!.isNotEmpty ? widget.videoData.title! : widget.videoData.videoTitle!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.displayLarge!.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                Row(
                  children: [
                    SvgPicture.asset(
                      AppIconAssets.videoSvgIcon,
                      height: 20,
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    Text(
                      FormatStringUtils.formatDuration(
                        widget.videoData.videoDuration!,
                      ),
                      style: textTheme.labelLarge!.copyWith(
                        color: ColorsPallete.blue80,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(
                      width: 2,
                    ),
                    Text(
                      "min",
                      style: textTheme.displaySmall!.copyWith(
                        color: ColorsPallete.blue80,
                      ),
                    )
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
