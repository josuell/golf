import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:pod_player/pod_player.dart';

class VideoWidget extends StatefulWidget {
  final String videoId;
  final bool? canDisplayToFullScreen;
  final bool? isLocked;
  final double? playIconSize;
  final Widget? firstVisual;
  final double? lockIconSize;
  final String defaultImageUrl;
  const VideoWidget({
    super.key,
    required this.videoId,
    this.isLocked = false,
    this.playIconSize = 65,
    this.firstVisual,
    this.lockIconSize = 65,
    required this.defaultImageUrl,
    this.canDisplayToFullScreen = false,
  });

  @override
  State<VideoWidget> createState() => _VideoWidgetState();
}

class _VideoWidgetState extends State<VideoWidget> {
  late PodPlayerController _controller;
  bool _isPlaying = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Map<String, String> headers = {
      "Authorization": 'Bearer ${ConstantValue.vimeoCredential}'
    };
    _controller = PodPlayerController(
      playVideoFrom: PlayVideoFrom.vimeoPrivateVideos(
        widget.videoId,
        httpHeaders: headers,
      ),
      podPlayerConfig: const PodPlayerConfig(
        autoPlay: false,
        isLooping: true,
        videoQualityPriority: [1080, 720, 480, 360],
      ),
    );

    _controller.addListener(() {
      setState(() {
        _isPlaying = _controller.isVideoPlaying;
      });
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isLocked! == true) {
      return isLocked();
    } else if (widget.isLocked! == false &&
        widget.canDisplayToFullScreen! == false) {
      return unlocked();
    }
    return unlockedAndToFullScreen();
  }

  isLocked() {
    return Stack(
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
    );
  }

  _defaultPodPlayer() {
    return PodVideoPlayer(
      controller: _controller,
      matchVideoAspectRatioToFrame: false,
      matchFrameAspectRatioToVideo: false,
      alwaysShowProgressBar: false,
    );
  }

  unlocked() {
    return Stack(
      fit: StackFit.expand,
      children: [
        CustomCachedImage(
          imageUrl: widget.defaultImageUrl,
        ),
        Visibility(visible: _isPlaying, child: _defaultPodPlayer()),
        Positioned.fill(
            child: Visibility(
          visible: !_isPlaying,
          child: Center(
            child: IconButton(
              icon: Icon(
                FontAwesomeIcons.play,
                color: Colors.white,
                size: widget.playIconSize ?? 65,
              ),
              onPressed: () {
                _controller.play();
                setState(() {
                  _isPlaying = !_isPlaying;
                });
              },
            ),
          ),
        ))
      ],
    );
  }

  unlockedAndToFullScreen() {
    return Stack(
      fit: StackFit.expand,
      children: [
        CustomCachedImage(
          imageUrl: widget.defaultImageUrl,
        ),
        Positioned.fill(
            child: Visibility(
          visible: !_isPlaying,
          child: Center(
            child: IconButton(
              icon: Icon(
                FontAwesomeIcons.play,
                color: Colors.white,
                size: widget.playIconSize ?? 65,
              ),
              onPressed: () {
                _showPopupVideo(context);
              },
            ),
          ),
        ))
      ],
    );
  }

  void _showPopupVideo(BuildContext context) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return OrientationBuilder(builder: (builder, orientation) {
            if (orientation == Orientation.landscape) {
              return SizedBox(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                child: _defaultPodPlayer(),
              );
            }
            return AlertDialog(
              insetPadding: const EdgeInsets.all(20),
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              content: SizedBox(
                height: 300,
                width: double.maxFinite,
                child: Center(
                  child: _defaultPodPlayer(),
                ),
              ),
            );
          });
        });
  }
}
