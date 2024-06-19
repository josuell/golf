import 'package:flutter/material.dart';
import 'package:pod_player/pod_player.dart';

class VideoPreview extends StatefulWidget {
  final PodVideoPlayer videoPreview;
  const VideoPreview({
    super.key,
    required this.videoPreview,
  });

  @override
  State<VideoPreview> createState() => _VideoPreviewState();
}

class _VideoPreviewState extends State<VideoPreview> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: widget.videoPreview,
      ),
    );
  }

  @override
  void dispose() {
    widget.videoPreview.controller.dispose();
    super.dispose();
  }
}
