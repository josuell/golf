import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/helper/provider/helper_provider.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_preview.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:pod_player/pod_player.dart';
import 'package:provider/provider.dart';

class VideoWidget extends StatefulWidget {
  final String videoId;
  final bool? canDisplayToFullScreen;
  final bool? isLocked;
  final double? playIconSize;
  final Widget? firstVisual;
  final double? lockIconSize;
  final double? height;
  final String defaultImageUrl;
  final VideoModel? video;
  final bool? autoPlay;

  const VideoWidget({
    super.key,
    required this.videoId,
    this.isLocked = false,
    this.playIconSize = 65,
    this.firstVisual,
    this.lockIconSize = 65,
    required this.defaultImageUrl,
    this.canDisplayToFullScreen = false,
    this.height,
    this.video,
    this.autoPlay = false,
  });

  @override
  State<VideoWidget> createState() => _VideoWidgetState();
}

class _VideoWidgetState extends State<VideoWidget> {
  final bool _isPlaying = false;
  PodPlayerController? _controller;
  bool _isViewed = false;
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    if (_controller != null) {
      _controller!.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isLocked! == true) {
      return isLocked();
    } else if (widget.isLocked! == false &&
        widget.canDisplayToFullScreen! == false) {
      return _defaultPodPlayer();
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

  Future<void> _viewVideo() async {
    if (widget.video != null) {
      await Provider.of<HelperProvider>(context, listen: false).viewedVideo(
        video: widget.video!,
      );
      setState(() {
        _isViewed = true;
      });
    }
  }

  _defaultPodPlayer() {
    Map<String, String> headers = {
      "Authorization": 'Bearer ${ConstantValue.vimeoCredential}'
    };
    _controller = PodPlayerController(
      playVideoFrom: PlayVideoFrom.vimeoPrivateVideos(
        widget.videoId,
        httpHeaders: headers,
      ),
      podPlayerConfig: PodPlayerConfig(
        autoPlay: widget.autoPlay!,
        isLooping: true,
        videoQualityPriority: [1080, 720, 480, 360],
      ),
    )..initialise();

    _controller!.addListener(
      () {
        var duration = _controller!.currentVideoPosition.inSeconds;
        if ((_controller!.totalVideoLength.inSeconds - duration) <= 6 &&
            !_isViewed) {
          _viewVideo();
        }
      },
    );
    return PodVideoPlayer(
      controller: _controller!,
      matchVideoAspectRatioToFrame: false,
      matchFrameAspectRatioToVideo: false,
      alwaysShowProgressBar: false,
      videoThumbnail: DecorationImage(
        fit: BoxFit.cover,
        image: CachedNetworkImageProvider(widget.defaultImageUrl),
      ),
    );
  }

  unlocked() {
    return Stack(
      fit: StackFit.expand,
      children: [
        CustomCachedImage(
          imageUrl: widget.defaultImageUrl,
        ),
        Visibility(
          visible: _isPlaying,
          child: _defaultPodPlayer(),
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
              onPressed: () {},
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
                _displayVideo(context);
              },
            ),
          ),
        ))
      ],
    );
  }

  void _displayVideo(BuildContext context) {
    pushScreenWithoutNavBar(
      context,
      VideoPreview(
        videoPreview: _defaultPodPlayer(),
      ),
    );
  }
}
