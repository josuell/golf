import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:pod_player/pod_player.dart';

class VideoWidget extends StatefulWidget {
  final String videoId;
  final bool? isLocked;
  final double? playIconSize;
  const VideoWidget({
    super.key,
    required this.videoId,
    this.isLocked,
    this.playIconSize = 65,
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
      playVideoFrom: PlayVideoFrom.vimeoPrivateVideos(widget.videoId,
          httpHeaders: headers),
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
    return Stack(
      fit: StackFit.expand,
      children: [
        PodVideoPlayer(
          controller: _controller,
          matchVideoAspectRatioToFrame: true,
          matchFrameAspectRatioToVideo: true,
          alwaysShowProgressBar: false,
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
}
