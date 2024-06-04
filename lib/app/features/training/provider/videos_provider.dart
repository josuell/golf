import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/training/service/videos/videos_service.dart';
import 'package:inside_golf_mobile/app/models/training/videos/video_category_model.dart';

class VideosProvider with ChangeNotifier {
  final VideosService _service = VideosService();
  bool onLoading = false;
  Map<CategoryType, List<VideoCategoryModel>> categoriesByType = {};
  changeLoading(bool onLoading) {
    this.onLoading = onLoading;
    notifyListeners();
  }

  Future<void> getCategories(CategoryType category) async {
    try {
      changeLoading(true);
      categoriesByType[category] = await _service.getCategories(category);
    } catch (error) {
      throw Exception(error);
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getVideos({required VideoCategoryModel category}) async {
    try {
      changeLoading(true);
      category.videos = await _service.getVideosByCategory(
        categoryId: category.id,
        category: category.categoryType,
      );
    } catch (error) {
      throw Exception(error);
    } finally {
      changeLoading(false);
    }
  }

  bool isNull(CategoryType category) {
    var checkIf = categoriesByType.containsKey(category);
    return !checkIf;
  }

  List<VideoCategoryModel> getCategoriesByKey(CategoryType type) {
    var checkif = isNull(type);
    if (checkif) {
      return [];
    }
    return categoriesByType[type]!;
  }
}
