import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:pod_player/pod_player.dart';

class VideoDetailsPreview extends StatefulWidget {
  final bool? isLocked;
  final double? playIconSize;
  final Widget? firstVisual;
  final double? lockIconSize;
  final double? height;
  final String defaultImageUrl;
  final void Function() onThumbnailClicked;
  final void Function(PodPlayerController controller)? videoController;

  const VideoDetailsPreview({
    super.key,
    this.isLocked = false,
    this.playIconSize = 65,
    this.firstVisual,
    this.lockIconSize = 65,
    required this.defaultImageUrl,
    this.height,
    this.videoController,
    required this.onThumbnailClicked,
  });

  @override
  State<VideoDetailsPreview> createState() => _VideoDetailsPreviewState();
}

class _VideoDetailsPreviewState extends State<VideoDetailsPreview> {
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isLocked!) {
      return isLocked();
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
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: CustomCachedImage(
              imageUrl: widget.defaultImageUrl,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: ColorsPallete.blue80.withOpacity(.6),
            ),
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
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: CustomCachedImage(
            imageUrl: widget.defaultImageUrl,
            defaultImageErrorPath: AppImageAssets.golf,
          ),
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
              widget.onThumbnailClicked();
            },
          ),
        ))
      ],
    );
  }
}
