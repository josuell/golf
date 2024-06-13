import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/helper/provider/helper_provider.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:pod_player/pod_player.dart';
import 'package:provider/provider.dart';

class VideoWidget extends StatefulWidget {
  final String videoId;
  final String videoUuid;
  final bool? canDisplayToFullScreen;
  final bool? isLocked;
  final double? playIconSize;
  final Widget? firstVisual;
  final double? lockIconSize;
  final double? height;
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
    this.height,
    required this.videoUuid,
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
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    if (_controller != null) {
      _controller!.dispose();
    }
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
    await Provider.of<HelperProvider>(context, listen: false).viewedVideo(
      videoUuid: widget.videoUuid,
    );
    setState(() {
      _isViewed = true;
    });
  }

  _defaultPodPlayer({bool autoPlay = false}) {
    Map<String, String> headers = {
      "Authorization": 'Bearer ${ConstantValue.vimeoCredential}'
    };
    _controller = PodPlayerController(
      playVideoFrom: PlayVideoFrom.vimeoPrivateVideos(
        widget.videoId,
        httpHeaders: headers,
      ),
      podPlayerConfig: PodPlayerConfig(
        autoPlay: autoPlay,
        isLooping: true,
        videoQualityPriority: [1080, 720, 480, 360],
      ),
    )..initialise();

    _controller!.addListener(
      () {
        var duration = _controller!.currentVideoPosition.inSeconds;
        if (duration >= 6 && !_isViewed) {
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
        image: NetworkImage(widget.defaultImageUrl),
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
          return Dialog(
            insetPadding: const EdgeInsets.all(20),
            backgroundColor: Colors.transparent,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: IntrinsicHeight(
              child: Center(
                child: _defaultPodPlayer(),
              ),
            ),
          );
        });
      },
    ).then(
      (value) => _controller!.dispose(),
    );
  }
}
