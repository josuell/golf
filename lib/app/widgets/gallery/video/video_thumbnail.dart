import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';

class VideoThumbnail extends StatefulWidget {
  final Image? thumbnail;
  const VideoThumbnail({super.key, this.thumbnail});

  @override
  State<VideoThumbnail> createState() => _VideoThumbnailState();
}

class _VideoThumbnailState extends State<VideoThumbnail> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: SizedBox(
        width: MediaQuery.of(context).size.width / 2 - 20,
        height: MediaQuery.of(context).size.width / 2 - 20,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            alignment: Alignment.center,
            children: [
              widget.thumbnail ??
                  Image.asset(
                    AppImageAssets.backgroundGif,
                    fit: BoxFit.cover,
                  ),
              const Icon(
                Icons.play_arrow_rounded,
                size: 92,
                color: Colors.white,
              )
            ],
          ),
        ),
      ),
    );
  }
}
