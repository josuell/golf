import 'package:inside_golf_mobile/app/models/training/videos/video_category_model.dart';

class VideosEndpoint {
  static categories(CategoryType category) {
    return "/api/training-video/${category == CategoryType.free ? "free" : "pros"}";
  }

  static categoryVideos(
      {required CategoryType category, required int categoryId}) {
    return "/api/training-video/pros/${category == CategoryType.free ? "free" : "pros"}/$categoryId";
  }
}
