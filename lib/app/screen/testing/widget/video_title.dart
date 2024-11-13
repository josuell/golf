import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../widgets/bar/custom_app_bar.dart';
import '../../../widgets/gallery/video/custom_better_player.dart';

class VideoTitle extends StatefulWidget {
  final String? title;
  final String url;
  const VideoTitle(this.url,{this.title,super.key});

  @override
  State<VideoTitle> createState() => _VideoTitleState();
}

class _VideoTitleState extends State<VideoTitle> {
  BetterPlayerController? _betterPlayerController;
  late String title;
  late String url;

  @override
  Widget build(BuildContext context) {
    return  Column(
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 13.0),
            child: SizedBox(
              width: MediaQuery.of(context).size.width,
              child: CustomAppBar(
                // isWhite: true,
                title:
                title,
              ),
            ),
          ),
        ),
        SafeArea(
          bottom: false,
          child: CustomBetterPlayer(
            controller: _betterPlayerController!,
          ),
        ),
      ],
    );
  }

  @override
  void initState() {
    super.initState();
    title = widget.title??"";
    url = widget.url;
    BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
      BetterPlayerDataSourceType.network, '',
      // provider.subProgramDetails!.video!.videoUrl!,
      videoFormat: BetterPlayerVideoFormat.hls,
    );
    _betterPlayerController = BetterPlayerController(
      const BetterPlayerConfiguration(
        autoPlay: true,
        showPlaceholderUntilPlay: true,
        autoDispose: false,
        // placeholder: CustomCachedImage(
        //   imageUrl: url,
        //   defaultImageErrorPath: "${ConstantValue.baseUrl}/image/image.png",
        //   fit: BoxFit.contain,
        // ),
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
  }
}
