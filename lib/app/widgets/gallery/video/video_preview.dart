import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/default_pod_playler.dart';

class VideoPreview extends StatefulWidget {
  final String videoId;
  final String defaultImageUrl;
  const VideoPreview({
    super.key,
    required this.videoId,
    required this.defaultImageUrl,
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
        child: DefaultPodPlayler(
          videoId: widget.videoId,
          defaultImageUrl: widget.defaultImageUrl,
        ),
      ),
    );
  }
}
