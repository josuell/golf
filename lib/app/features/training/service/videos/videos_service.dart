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
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';


class VideosService {
  final DioClient _api = DioClient();

  Future<List<VideoModel>> getTop10() async {
    var topTenKey = SharedPreferenceKey.topTen;
    var topTenDate = SharedPreferenceKey.topTenDate;
    try {
      final prefs = await SharedPreferences.getInstance();
      final cachedData = prefs.getString(topTenKey);
      final cachedDate = prefs.getString(topTenDate);
      DateTime today = DateTime.now();
      String formattedDate = DateFormat('yyyy-MM-dd').format(today);
      if (cachedData != null && (cachedDate!=null && cachedDate.compareTo(formattedDate.toString())==0)) {
        final decodedData = jsonDecode(cachedData) as List;
        return decodedData.map((json) => VideoModel.fromJson(json)).toList();
      }

      Response response = await _api.dio().then(
            (value) => value.get(
          VideosEndpoint.top10,
        ),
      );

      final videos = (response.data["hydra:member"] as List)
          .map((json) => VideoModel.fromJson(json))
          .toList();

      final encodedData = jsonEncode(videos.map((video) => video.toJson()).toList());
      prefs.setString(topTenKey, encodedData);
      prefs.setString(topTenDate, formattedDate.toString());

      return videos;
    } catch (e) {
      throw Exception(e);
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
