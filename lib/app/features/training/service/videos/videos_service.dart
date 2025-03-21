import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/constants/shared_preference_key.dart';
import 'package:inside_golf_mobile/app/features/training/service/videos/videos_endpoint.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/models/training/custom_section/custom_section_model.dart';
import 'package:inside_golf_mobile/app/models/training/videos/custom_category_model.dart';
import 'package:inside_golf_mobile/app/models/training/videos/enum_category_type.dart';
import 'package:inside_golf_mobile/app/models/training/videos/free_category_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';
import 'package:inside_golf_mobile/utils/shared_preference_utils.dart';

class VideosService {
  final DioClient _api = DioClient();

  Future<List<VideoModel>> getTop10() async {
    var topTenKey = SharedPreferenceKey.topTen;
    var topTenDate = SharedPreferenceKey.topTenDate;
    try {
      final prefs = SharedPreferencesUtils.instance;
      String cachedTop10Data = "";
      DateTime cachedDate = DateTime.now();
      List<VideoModel> videos = [];
      bool dataCachedExist = await prefs.isKeyExist(topTenKey) && await prefs.isKeyExist(topTenDate);
      if (dataCachedExist) {
        cachedTop10Data = await prefs.getStringValue(topTenKey);
        String date = await prefs.getStringValue(topTenDate);
        cachedDate = DateTime.tryParse(date)!;

        DateTime today = DateTime.now();

        int dateDiff = cachedDate.difference(today).inDays;

        if (dateDiff == 0) {
          final decodedData = jsonDecode(cachedTop10Data) as List;
          videos = decodedData.map((json) => VideoModel.fromJson(json)).toList();
        } else {
          videos = await getVideoTop10FromServer();
        }
      } else {
        videos = await getVideoTop10FromServer();
      }
      return videos;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<List<VideoModel>> getVideoTop10FromServer() async {
    try {
      Response response = await _api.dio().then(
            (value) => value.get(
              VideosEndpoint.top10,
            ),
          );

      final videos = (response.data["hydra:member"] as List).map((json) => VideoModel.fromJson(json)).toList();

      final today = DateTime.now();
      final encodedData = jsonEncode(videos.map((video) => video.toJson()).toList());
      await SharedPreferencesUtils.instance.setStringValue(SharedPreferenceKey.topTen, encodedData);
      await SharedPreferencesUtils.instance.setStringValue(SharedPreferenceKey.topTenDate, today.toString());
      return videos;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<FreeCategoryModel>> getFreeCategories() async {
    try {
      Response response = await _api.dio().then((value) => value.get(VideosEndpoint.freeCategories));
      return (response.data["hydra:member"] as List).map((json) => FreeCategoryModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception();
    }
  }

  Future<List<VideoModel>> getVideosByCategory({
    required int categoryId,
    required CategoryType category,
  }) async {
    try {
      Response response = await _api.dio().then(
            (value) => value.get(
              VideosEndpoint.categoryVideos(
                category: category,
                categoryId: categoryId,
              ),
            ),
          );
      return (response.data["videos"] as List).map((json) => VideoModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception();
    }
  }

  Future<List<CustomSectionModel>> getCustomSections() async {
    try {
      Response response = await _api.dio().then((value) => value.get(VideosEndpoint.customSectionList));
      return (response.data["hydra:member"] as List).map((json) => CustomSectionModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<List<CustomCategoryModel>> getCustomCategories(int videoCateId) async {
    try {
      Response response = await _api.dio().then((value) => value.get(VideosEndpoint.customCategory(videoCateId)));
      return (response.data["trainingVideoCategories"] as List).map((json) => CustomCategoryModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception();
    }
  }

  Future<List<VideoModel>> getCustomVideosByCategory({
    required int categoryId,
  }) async {
    try {
      Response response = await _api.dio().then(
            (value) => value.get(
              VideosEndpoint.customCategoryVideos(
                categoryId,
              ),
            ),
          );
      return (response.data["videos"] as List).map((json) => VideoModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception();
    }
  }
}
