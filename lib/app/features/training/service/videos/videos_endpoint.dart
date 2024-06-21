import 'package:inside_golf_mobile/app/models/training/videos/video_category_model.dart';

class VideosEndpoint {
  static const top10 = "/api/video/rating";
  static categories(CategoryType category) {
    return "/api/training-video/${category == CategoryType.free ? "frees" : "pros"}";
  }

  static categoryVideos(
      {required CategoryType category, required int categoryId}) {
    return "/api/training-video/${category == CategoryType.free ? "frees" : "pros"}/$categoryId";
  }

  static const String customSectionList = '/api/training/homepage/sections';
  static String customCategory(int videoCategoryId) {
    return '/api/training/homepage/section/$videoCategoryId/categories';
  }

  static String customCategoryVideos(int categoryId) {
    return '/api/training/homepage/section/category/$categoryId/videos';
  }

  static String customListVideos(int categoryId) {
    return '/api/training/homepage/section/category/1/videos';
  }
}
