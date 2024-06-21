import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/training/service/videos/videos_service.dart';
import 'package:inside_golf_mobile/app/models/training/custom_section/custom_section_model.dart';
import 'package:inside_golf_mobile/app/models/training/videos/video_category_model.dart';
import 'package:inside_golf_mobile/app/models/training/videos/video_model.dart';

class VideosProvider with ChangeNotifier {
  final VideosService _service = VideosService();
  bool isLoading = false;
  bool hasError = false;

  List<VideoCategoryModel> proVideoList = [];
  List<VideoCategoryModel> freeVideoList = [];
  List<VideoCategoryModel> otherVideoList = [];
  List<CustomSectionModel> customSectionList = [];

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

  Future<void> getVideoCategories({
    required CategoryType category,
    bool? setGlobalList = false,
  }) async {
    try {
      changeLoading(true);
      List<VideoCategoryModel> freeList = [];
      List<VideoCategoryModel> proList = [];
      if (category == CategoryType.pro) {
        proList = await _service.getCategories(category);
        proVideoList = proList;
        if (setGlobalList!) {
          setGlobalVideoCategoryList(proList);
        }
      } else if (category == CategoryType.free) {
        freeList = await _service.getCategories(category);
        freeVideoList = freeList;
        if (setGlobalList!) {
          setGlobalVideoCategoryList(freeList);
        }
      }
    } catch (error) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getCustomVideoCategories({
    required int sectionId,
  }) async {
    try {
      changeLoading(true);
      List<VideoCategoryModel> list =
          await _service.getCustomCategories(sectionId);
      setGlobalVideoCategoryList(list);
    } catch (error) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getCustomSectionList() async {
    try {
      changeLoading(true);
      customSectionList = await _service.getCustomSections();
    } catch (error) {
      throw Exception(error);
    } finally {
      changeLoading(false);
    }
  }

  void setGlobalVideoCategoryList(List<VideoCategoryModel> videoCategories) {
    globalCategoryList.clear();
    globalCategoryList.addAll(videoCategories);
    notifyListeners();
  }

  Future<void> getVideos({
    required VideoCategoryModel category,
  }) async {
    try {
      changeLoading(true);
      if (category.categoryType != CategoryType.other) {
        category.videos = await _service.getVideosByCategory(
          categoryId: category.id,
          category: category.categoryType!,
        );
      } else {
        category.videos = await _service.getCustomVideosByCategory(
          categoryId: category.id,
        );
      }
    } catch (error) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }
}
