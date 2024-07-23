import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/default_pod_playler.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_preview.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:pod_player/pod_player.dart';

class VideoDetailsPreview extends StatefulWidget {
  final String? videoId;
  final String? vimeoUrl;
  final bool? canDisplayToFullScreen;
  final bool? isLocked;
  final double? playIconSize;
  final Widget? firstVisual;
  final double? lockIconSize;
  final double? height;
  final String defaultImageUrl;
  final VideoModel? video;
  final bool? autoPlay;
  final void Function()? onThumbnailClicked;
  final void Function(PodPlayerController controller)? videoController;

  const VideoDetailsPreview({
    super.key,
    this.videoId,
    this.isLocked = false,
    this.playIconSize = 65,
    this.firstVisual,
    this.lockIconSize = 65,
    required this.defaultImageUrl,
    this.canDisplayToFullScreen = false,
    this.height,
    this.video,
    this.autoPlay = false,
    this.videoController,
    this.onThumbnailClicked,
    this.vimeoUrl,
  });

  @override
  State<VideoDetailsPreview> createState() => _VideoDetailsPreviewState();
}

class _VideoDetailsPreviewState extends State<VideoDetailsPreview>
    with AutomaticKeepAliveClientMixin {
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    if (widget.isLocked!) {
      return isLocked();
    } else if (!widget.isLocked! && !widget.canDisplayToFullScreen!) {
      return DefaultPodPlayler(
        videoId: widget.videoId,
        vimeoUrl: widget.vimeoUrl,
        defaultImageUrl: widget.defaultImageUrl,
        controller: (controller) {
          if (widget.videoController != null) {
            widget.videoController!(controller);
          }
        },
      );
    }
    return unlockedAndToFullScreen();
  }

  isLocked() {
    return SizedBox(
      width: double.maxFinite,
      height: widget.height ?? 60,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CustomCachedImage(
            imageUrl: widget.defaultImageUrl,
          ),
          Container(
            color: ColorsPallete.blue80.withOpacity(.6),
          ),
          Positioned.fill(
            child: Center(
              child: SvgPicture.asset(
                AppIconAssets.lockIcon2,
                width: widget.lockIconSize,
                height: widget.lockIconSize,
              ),
            ),
          )
        ],
      ),
    );
  }

  unlockedAndToFullScreen() {
    return Stack(
      fit: StackFit.expand,
      children: [
        CustomCachedImage(
          imageUrl: widget.defaultImageUrl,
          defaultImageErrorPath: AppImageAssets.golf,
        ),
        Positioned.fill(
            child: Center(
          child: IconButton(
            icon: Icon(
              FontAwesomeIcons.play,
              color: Colors.white,
              size: widget.playIconSize ?? 65,
            ),
            onPressed: () {
              if (widget.onThumbnailClicked != null) {
                widget.onThumbnailClicked!();
              }
              _displayVideo(context);
            },
          ),
        ))
      ],
    );
  }

  void _displayVideo(BuildContext context) {
    pushScreenWithoutNavBar(
      context,
      VideoPreview(
        videoId: widget.videoId,
        defaultImageUrl: widget.defaultImageUrl,
        video: widget.video,
        vimeoUrl: widget.vimeoUrl,
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
