import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:inside_golf_mobile/app/features/helper/provider/helper_provider.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_back_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/custom_better_player.dart';
import 'package:provider/provider.dart';

class VideoPreviewPlayer extends StatefulWidget {
  final String videoUrl;
  final String? defaultImageUrl;
  final bool? autoPlay;
  final bool? isLocalVideo;
  final VideoModel? video;
  final bool? isPortrait;
  final BetterPlayerVideoFormat? format;
  const VideoPreviewPlayer({
    super.key,
    this.defaultImageUrl,
    required this.videoUrl,
    this.autoPlay = true,
    this.video,
    this.isLocalVideo = false,
    this.isPortrait = false,
    required this.format,
  });

  @override
  State<VideoPreviewPlayer> createState() => _VideoPreviewPlayerState();
}

class _VideoPreviewPlayerState extends State<VideoPreviewPlayer> {
  late BetterPlayerController _betterPlayerController;
  bool isPortrait = false;
  double aspectRatio = 16 / 9;

  @override
  void initState() {
    BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
      widget.isLocalVideo! ? BetterPlayerDataSourceType.file : BetterPlayerDataSourceType.network,
      widget.videoUrl,
      videoFormat: !widget.isLocalVideo! ? widget.format : null,
      // cacheConfiguration: BetterPlayerCacheConfiguration(
      //   useCache: true,
      //   preCacheSize: 10 * 1024 * 1024,
      //   maxCacheSize: 10 * 1024 * 1024,
      //   maxCacheFileSize: 10 * 1024 * 1024,
      //   key: widget.video != null
      //       ? widget.video!.uuid
      //       : widget.videoUrl.split("/").last,
      // ),
    );
    _betterPlayerController = BetterPlayerController(
      const BetterPlayerConfiguration(
        autoPlay: true,
        autoDetectFullscreenDeviceOrientation: true,
        autoDetectFullscreenAspectRatio: true,
        deviceOrientationsAfterFullScreen: [
          DeviceOrientation.portraitUp,
          DeviceOrientation.portraitDown,
        ],
        deviceOrientationsOnFullScreen: [
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ],
      ),
      betterPlayerDataSource: betterPlayerDataSource,
    );
    _betterPlayerController.addEventsListener(_videoResolution);
    if (widget.video != null) {
      _betterPlayerController.videoPlayerController!.addListener(_durationChanged);
    }
    super.initState();
  }

  void _videoResolution(BetterPlayerEvent event) async {
    if (event.betterPlayerEventType == BetterPlayerEventType.initialized) {
      final videoInfo = _betterPlayerController.videoPlayerController?.value;
      if (videoInfo != null) {
        aspectRatio = videoInfo.size!.aspectRatio;
        _betterPlayerController.setOverriddenAspectRatio(aspectRatio);
      }
    }
  }

  void disposeController() {
    if (widget.video != null) {
      _betterPlayerController.videoPlayerController!.removeListener(_durationChanged);
    }
    _betterPlayerController.pause();
    _betterPlayerController.dispose();
  }

  @override
  void dispose() {
    disposeController();
    super.dispose();
  }

  void _durationChanged() async {
    final position = _betterPlayerController.videoPlayerController?.value.position;
    final totalDuration = _betterPlayerController.videoPlayerController?.value.duration;
    if (position != null && totalDuration != null) {
      if (position.inSeconds == totalDuration.inSeconds - 6 && !widget.video!.isViewed!) {
        await Provider.of<HelperProvider>(context, listen: false).viewedVideo(
          video: widget.video!,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: AspectRatio(
                    aspectRatio: aspectRatio,
                    child: CustomBetterPlayer(
                      controller: _betterPlayerController,
                      thumbnailUrl: widget.defaultImageUrl!,
                      isPortrait: widget.isPortrait,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 16,
            top: 50,
            child: CustomBackButton(
              isWhite: true,
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ),
        ],
      ),
    );
  }
}
