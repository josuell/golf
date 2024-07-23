import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/default_pod_playler.dart';

class VideoUtils {
  static void displayVideo({
    required BuildContext context,
    required String videoId,
    required String defaultImageUrl,
    required VideoModel videoModel,
  }) {
    showGeneralDialog(
      context: context,
      pageBuilder: (context, animation, secondaryAnimation) {
        return DefaultPodPlayler(
          videoId: videoId,
          defaultImageUrl: defaultImageUrl,
          video: videoModel,
        );
      },
    );
  }
}
