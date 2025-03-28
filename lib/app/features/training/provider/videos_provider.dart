import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/training/service/videos/videos_service.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/models/training/custom_section/custom_section_model.dart';
import 'package:inside_golf_mobile/app/models/training/videos/custom_category_model.dart';
import 'package:inside_golf_mobile/app/models/training/videos/free_category_model.dart';

class VideosProvider with ChangeNotifier {
  final VideosService _service = VideosService();
  bool isLoading = false;
  bool isTop10Loading = false;
  bool hasError = false;

  List<FreeCategoryModel> freeCategoryList = [];
  List<VideoModel> freeVideoList = [];

  List<CustomSectionModel> customSectionList = [];
  List<CustomCategoryModel> customCategoryList = [];
  List<VideoModel> customVideoList = [];

  List<FreeCategoryModel> freeCategorySearch = [];
  List<CustomCategoryModel> customCategorySearch = [];

  List<VideoModel> top10 = [];

  changeLoading(bool isLoading) {
    this.isLoading = isLoading;
    notifyListeners();
  }

  changeTop10Loading(bool isLoading) {
    isTop10Loading = isLoading;
    notifyListeners();
  }

  void resetError() {
    hasError = false;
    notifyListeners();
  }

  Future<void> getTop10() async {
    try {
      changeTop10Loading(true);
      if (top10.isNotEmpty) {
        top10.clear();
      }
      notifyListeners();
      top10 = await _service.getTop10();
    } catch (error) {
      hasError = true;
    } finally {
      changeTop10Loading(false);
    }
  }

  Future<void> getFreeCategories() async {
    try {
      changeLoading(true);
      List<FreeCategoryModel> freeList = await _service.getFreeCategories();
      freeCategoryList.clear();
      freeCategoryList = freeList;
      freeCategorySearch.clear();
      freeCategorySearch = freeList;
    } catch (error) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  void setFreeVideoList(FreeCategoryModel freeCategoryModel) {
    freeVideoList = freeCategoryModel.videos!;
    notifyListeners();
  }

  void searchFreeCategory(String value) {
    freeCategorySearch = freeCategoryList
        .where(
          (element) => element.title!.toLowerCase().contains(value.toLowerCase()),
        )
        .toList();
    notifyListeners();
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

  Future<void> getCustomVideoCategories({
    required int sectionId,
  }) async {
    try {
      changeLoading(true);
      List<CustomCategoryModel> list = await _service.getCustomCategories(sectionId);
      customCategoryList.clear();
      customCategoryList = list;
      customCategorySearch.clear();
      customCategorySearch = list;
    } catch (error) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  void searchCustomCategory(String value) {
    customCategorySearch = customCategoryList
        .where(
          (element) => element.title.toLowerCase().contains(value.toLowerCase()),
        )
        .toList();
    notifyListeners();
  }

  void setCustomVideoList(CustomCategoryModel customCategoryModel) {
    customVideoList.clear();
    customVideoList = customCategoryModel.videos;
    notifyListeners();
  }

  Future<void> getCustomVideos({
    required CustomCategoryModel customCategory,
  }) async {
    try {
      changeLoading(true);
      customCategory.videos = await _service.getCustomVideosByCategory(
        categoryId: customCategory.id,
      );
      setCustomVideoList(customCategory);
    } catch (error) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  // Future<void> getFreeVideos() async {
  //   try {
  //     changeLoading(true);
  //     List<FreeCategoryModel> list = await _service.getFreeCategories();
  //     freeVideoList.clear();
  //     freeVideoList = list;
  //     freeVideoSearch.clear();
  //     freeVideoSearch = list;
  //   } catch (error) {
  //     hasError = true;
  //   } finally {
  //     changeLoading(false);
  //   }
  // }
}
