import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/custom_better_playler.dart';

class VideoUtils {
  static void displayVideo({
    required BuildContext context,
    required String videoId,
    required String defaultImageUrl,
    VideoModel? videoModel,
  }) {
    showGeneralDialog(
      context: context,
      pageBuilder: (context, animation, secondaryAnimation) {
        return CustomBetterPlayler(
          defaultImageUrl: defaultImageUrl,
          videoUrl: videoModel!.videoUrl!,
          video: videoModel,
        );
      },
    );
  }
}
