import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/helper/provider/helper_provider.dart';
import 'package:pod_player/pod_player.dart';
import 'package:provider/provider.dart';

class DefaultPodPlayler extends StatefulWidget {
  final String? videoId;
  final String? vimeoUrl;
  final void Function(int duration, int totalDuration)? durationChanged;
  final String defaultImageUrl;
  final void Function(PodPlayerController controller)? controller;
  const DefaultPodPlayler({
    super.key,
    required this.videoId,
    this.durationChanged,
    required this.defaultImageUrl,
    this.controller,
    this.vimeoUrl,
  });

  @override
  State<DefaultPodPlayler> createState() => _DefaultPodPlaylerState();
}

class _DefaultPodPlaylerState extends State<DefaultPodPlayler> {
  // with WidgetsBindingObserver {
  late PodPlayerController _controller;
  @override
  void initState() {
    super.initState();
    Map<String, String> headers = {
      "Authorization": 'Bearer ${ConstantValue.vimeoCredential}'
    };
    _controller = PodPlayerController(
      playVideoFrom: PlayVideoFrom.vimeoPrivateVideos(
        widget.videoId!,
        httpHeaders: headers,
      ),
      podPlayerConfig: const PodPlayerConfig(
        autoPlay: true,
        isLooping: true,
        videoQualityPriority: [1080, 720, 480, 360],
      ),
    )..initialise().then((value) {
        widget.controller!(_controller);
      });

    _controller.addListener(_durationChanged);
    // WidgetsBinding.instance.addObserver(this);
  }

  void disposeController() {
    _controller.removeListener(_durationChanged);
    _controller.pause();
    _controller.dispose();
    // WidgetsBinding.instance.removeObserver(this);
  }

  // @override
  // void didChangeMetrics() {
  //   super.didChangeMetrics();
  //   final orientation = MediaQuery.of(context).orientation;
  //   if (orientation == Orientation.landscape) {
  //     _controller.enableFullScreen();
  //   } else {
  //     _controller.disableFullScreen(context);
  //   }
  // }

  @override
  void dispose() {
    disposeController();
    super.dispose();
  }

  _durationChanged() {
    if (widget.durationChanged != null) {
      widget.durationChanged!(
        _controller.currentVideoPosition.inSeconds,
        _controller.totalVideoLength.inSeconds,
      );
    }
    if (mounted) {
      // if (_controller.isFullScreen) {
      //   SystemChrome.setPreferredOrientations([
      //     DeviceOrientation.landscapeLeft,
      //     DeviceOrientation.landscapeRight,
      //   ]);
      // } else {
      //   SystemChrome.setPreferredOrientations([
      //     DeviceOrientation.portraitUp,
      //     DeviceOrientation.portraitDown,
      //   ]);
      // }
      Provider.of<HelperProvider>(context, listen: false)
          .setBottomNavbarVisibility(
        _controller.isFullScreen,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        PodVideoPlayer(
          controller: _controller,
          matchVideoAspectRatioToFrame: false,
          matchFrameAspectRatioToVideo: false,
          alwaysShowProgressBar: false,
          videoThumbnail: DecorationImage(
            fit: BoxFit.cover,
            image: CachedNetworkImageProvider(widget.defaultImageUrl),
          ),
        ),
      ],
    );
  }
}
