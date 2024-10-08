import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_preview_player.dart';

class VideoUtils {
  static void displayVideo({
    required BuildContext context,
    required String videoUrl,
    required String defaultImageUrl,
    VideoModel? videoModel,
  }) {
    showGeneralDialog(
      context: context,
      pageBuilder: (context, animation, secondaryAnimation) {
        return VideoPreviewPlayer(
          defaultImageUrl: defaultImageUrl,
          videoUrl: videoUrl,
          video: videoModel,
        );
      },
    );
  }
}
