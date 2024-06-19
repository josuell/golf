import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/training/service/videos/videos_service.dart';
import 'package:inside_golf_mobile/app/models/training/videos/video_category_model.dart';
import 'package:inside_golf_mobile/app/models/training/videos/video_model.dart';

class VideosProvider with ChangeNotifier {
  final VideosService _service = VideosService();
  bool isLoading = false;
  bool hasError = false;

  List<VideoCategoryModel> proVideoList = [];
  List<VideoCategoryModel> freeVideoList = [];
  List<VideoCategoryModel> otherVideoList = [];

  List<VideoCategoryModel> globalCategoryList = [];

  List<VideoModel> top10 = [];

  changeLoading(bool isLoading) {
    this.isLoading = isLoading;
    notifyListeners();
  }

  void resetError() {
    hasError = false;
    notifyListeners();
  }

  Future<void> getTop10() async {
    try {
      changeLoading(true);
      top10 = await _service.getTop10();
    } catch (error) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getCategories(CategoryType category) async {
    try {
      changeLoading(true);
      List<VideoCategoryModel> list = await _service.getCategories(category);
      globalCategoryList.clear();
      globalCategoryList = list;
      if (category == CategoryType.pro) {
        proVideoList = list;
      } else if (category == CategoryType.free) {
        freeVideoList = list;
      } else {
        otherVideoList = list;
      }
    } catch (error) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getVideos({required VideoCategoryModel category}) async {
    try {
      changeLoading(true);
      category.videos = await _service.getVideosByCategory(
        categoryId: category.id,
        category: category.categoryType!,
      );
    } catch (error) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }
}
