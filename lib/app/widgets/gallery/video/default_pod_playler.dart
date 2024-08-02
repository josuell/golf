import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/helper/provider/helper_provider.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_back_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:pod_player/pod_player.dart';
import 'package:provider/provider.dart';

class DefaultPodPlayler extends StatefulWidget {
  final String? videoId;
  final String? vimeoUrl;
  final String? defaultImageUrl;
  final bool? autoPlay;
  final VideoModel? video;
  const DefaultPodPlayler({
    super.key,
    required this.videoId,
    this.defaultImageUrl,
    this.vimeoUrl,
    this.autoPlay = true,
    this.video,
  });

  @override
  State<DefaultPodPlayler> createState() => _DefaultPodPlaylerState();
}

class _DefaultPodPlaylerState extends State<DefaultPodPlayler> {
  // with WidgetsBindingObserver {
  late final PodPlayerController controller;
  bool isInitialised = false;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      Map<String, String> headers = {
        "Authorization": 'Bearer ${ConstantValue.vimeoCredential}'
      };
      controller = PodPlayerController(
        playVideoFrom: PlayVideoFrom.vimeoPrivateVideos(
          widget.videoId!,
          httpHeaders: headers,
        ),
        podPlayerConfig: const PodPlayerConfig(
          autoPlay: true,
          isLooping: true,
          videoQualityPriority: [1080, 720, 480, 360],
        ),
      );

      // controller.changeVideo(
      //   playVideoFrom: PlayVideoFrom.vimeoPrivateVideos(
      //     widget.videoId!,
      //     httpHeaders: headers,
      //   ),
      //   playerConfig: const PodPlayerConfig(
      //     autoPlay: true,
      //     isLooping: true,
      //     videoQualityPriority: [1080, 720, 480, 360],
      //   ),
      // );

      await controller.initialise().then((onValue) {
        controller.play();
        setState(() {
          isInitialised = true;
        });
      });

      if (widget.video != null) {
        controller.addListener(_durationChanged);
      }
    });
    super.initState();
  }

  void disposeController() {
    if (widget.video != null) {
      controller.removeListener(_durationChanged);
    }
    controller.dispose();
  }

  @override
  void dispose() {
    disposeController();
    super.dispose();
  }

  _durationChanged() async {
    if (controller.currentVideoPosition.inSeconds ==
            controller.totalVideoLength.inSeconds - 6 &&
        !widget.video!.isViewed!) {
      await Provider.of<HelperProvider>(context, listen: false).viewedVideo(
        video: widget.video!,
      );
    }

    if (mounted) {
      Provider.of<HelperProvider>(context, listen: false)
          .setBottomNavbarVisibility(
        controller.isFullScreen,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
              child: !isInitialised
                  ? Center(
                      child: SizedBox(
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            CustomCachedImage(
                              imageUrl: widget.defaultImageUrl ??
                                  "${ConstantValue.baseUrl}/image/image.png",
                            ),
                            const CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    )
                  : PodVideoPlayer(
                      controller: controller,
                      matchVideoAspectRatioToFrame: true,
                      matchFrameAspectRatioToVideo: true,
                      alwaysShowProgressBar: false,
                      videoThumbnail: widget.defaultImageUrl!.isEmpty
                          ? const DecorationImage(
                              fit: BoxFit.cover,
                              image: AssetImage(AppImageAssets.golf),
                            )
                          : DecorationImage(
                              fit: BoxFit.cover,
                              image: CachedNetworkImageProvider(
                                widget.defaultImageUrl ??
                                    "${ConstantValue.baseUrl}/image/image.png",
                              ),
                            ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
