import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/helper/provider/helper_provider.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_back_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/default_pod_playler.dart';
import 'package:provider/provider.dart';

class VideoPreview extends StatefulWidget {
  final String? videoId;
  final String? vimeoUrl;
  final String defaultImageUrl;
  final VideoModel? video;
  const VideoPreview({
    super.key,
    required this.videoId,
    required this.defaultImageUrl,
    this.video,
    this.vimeoUrl,
  });

  @override
  State<VideoPreview> createState() => _VideoPreviewState();
}

class _VideoPreviewState extends State<VideoPreview> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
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
          DefaultPodPlayler(
            videoId: widget.videoId,
            vimeoUrl: widget.vimeoUrl,
            defaultImageUrl: widget.defaultImageUrl,
            durationChanged: (current, length) async {
              if (widget.video != null) {
                if (current == length - 6 && !widget.video!.isViewed!) {
                  await Provider.of<HelperProvider>(context, listen: false)
                      .viewedVideo(
                    video: widget.video!,
                  );
                }
              }
            },
          ),
        ],
      ),
    );
  }
}
