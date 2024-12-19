import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter_video_info/flutter_video_info.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_preview_player.dart';

class VideoUtils {
  static bool _isUrl(String input) {
    final Uri uri = Uri.tryParse(input) ?? Uri();
    return uri.hasScheme && (uri.scheme == 'http' || uri.scheme == 'https');
  }

  static bool isLocalPath(String input) {
    return !_isUrl(input);
  }

  static Future<void> displayVideo({
    required BuildContext context,
    required String videoUrl,
    required String defaultImageUrl,
    VideoModel? videoModel,

    /* 
        Add format when the video url has a special format
        Put null value when the video url is just a simple video url path.
        example : 
        hls format : https://demo.unified-streaming.com/k8s/features/stable/video/tears-of-steel/tears-of-steel.ism/.m3u8
        normal format : http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/Sintel.mp4
    */

    required BetterPlayerVideoFormat? format,
    bool? isLocalVideo = false,
  }) async {
    int orientation = 0;
    if (isLocalPath(videoUrl)) {
      VideoData? videoInformation = await getMediaInformation(videoUrl);
      orientation = videoInformation!.orientation ?? 0;
    }

    bool isPortrait = (videoOrientation(orientation) == "portrait");

    showGeneralDialog(
      context: context,
      pageBuilder: (context, animation, secondaryAnimation) {
        return VideoPreviewPlayer(
          defaultImageUrl: defaultImageUrl,
          videoUrl: videoUrl,
          video: videoModel,
          isLocalVideo: isLocalVideo,
          isPortrait: isPortrait,
          format: format,
        );
      },
    );
  }

  static String videoOrientation(int orientation) {
    switch (orientation) {
      case 90:
        return "portrait";
      case 270:
        return "portrait";
      case 180:
        return "landscape";
      case 0:
        return "landscape";
      default:
        return "landscape";
    }
  }

  static Future<VideoData?> getMediaInformation(String path) async {
    final videoInfo = FlutterVideoInfo();
    var info = await videoInfo.getVideoInfo(path);
    return info;
  }
}
