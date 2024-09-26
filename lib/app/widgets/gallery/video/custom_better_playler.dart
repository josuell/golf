import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/helper/provider/helper_provider.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_back_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:provider/provider.dart';

class CustomBetterPlayler extends StatefulWidget {
  final String videoUrl;
  final String? defaultImageUrl;
  final bool? autoPlay;
  final VideoModel? video;
  final bool? isMainVideo;
  const CustomBetterPlayler({
    super.key,
    this.defaultImageUrl,
    required this.videoUrl,
    this.autoPlay = true,
    this.video,
    this.isMainVideo = false,
  });

  @override
  State<CustomBetterPlayler> createState() => _CustomBetterPlaylerState();
}

class _CustomBetterPlaylerState extends State<CustomBetterPlayler> {
  late BetterPlayerController _betterPlayerController;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
        BetterPlayerDataSourceType.network,
        widget.videoUrl,
        videoFormat: BetterPlayerVideoFormat.hls,
        cacheConfiguration: BetterPlayerCacheConfiguration(
          useCache: true,
          preCacheSize: 10 * 1024 * 1024,
          maxCacheSize: 10 * 1024 * 1024,
          maxCacheFileSize: 10 * 1024 * 1024,

          ///Android only option to use cached video between app sessions
          key: widget.videoUrl,
        ),
      );
      _betterPlayerController = BetterPlayerController(
        BetterPlayerConfiguration(
          autoPlay: true,
          aspectRatio: 16 / 9,
          placeholder: CustomCachedImage(
            imageUrl: widget.defaultImageUrl!,
            defaultImageErrorPath: "${ConstantValue.baseUrl}/image/image.png",
          ),
          controlsConfiguration: const BetterPlayerControlsConfiguration(
            enableQualities: true, // Enable quality control options
          ),
        ),
        betterPlayerDataSource: betterPlayerDataSource,
      );

      if (widget.video != null) {
        _betterPlayerController.videoPlayerController!
            .addListener(_durationChanged);
      }
    });
    super.initState();
  }

  void disposeController() {
    if (widget.video != null) {
      _betterPlayerController.videoPlayerController!
          .removeListener(_durationChanged);
    }
    _betterPlayerController.dispose();
  }

  @override
  void dispose() {
    disposeController();
    super.dispose();
  }

  void _durationChanged() async {
    final position =
        _betterPlayerController.videoPlayerController?.value.position;
    final totalDuration =
        _betterPlayerController.videoPlayerController?.value.duration;
    if (position!.inSeconds == totalDuration!.inSeconds - 6 &&
        !widget.video!.isViewed!) {
      await Provider.of<HelperProvider>(context, listen: false).viewedVideo(
        video: widget.video!,
      );
    }

    if (mounted) {
      Provider.of<HelperProvider>(context, listen: false)
          .setBottomNavbarVisibility(
        _betterPlayerController.isFullScreen,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.isMainVideo!
        ? BetterPlayer(
            controller: _betterPlayerController,
          )
        : Scaffold(
            backgroundColor: Colors.black,
            body: Stack(
              alignment: Alignment.center,
              children: [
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
                Positioned.fill(
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: BetterPlayer(
                      controller: _betterPlayerController,
                    ),
                  ),
                ),
              ],
            ),
          );
  }
}
