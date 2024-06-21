import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/training/service/videos/videos_endpoint.dart';
import 'package:inside_golf_mobile/app/models/training/custom_section/custom_section_model.dart';
import 'package:inside_golf_mobile/app/models/training/videos/video_category_model.dart';
import 'package:inside_golf_mobile/app/models/training/videos/video_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

class VideosService {
  final DioClient _api = DioClient();

  Future<List<VideoModel>> getTop10() async {
    Response response = await _api.dio().then(
          (value) => value.get(
            VideosEndpoint.top10,
          ),
        );
    return (response.data["hydra:member"] as List)
        .map((json) => VideoModel.fromJson(json))
        .toList();
  }

  Future<List<VideoCategoryModel>> getCategories(CategoryType category) async {
    Response response = await _api
        .dio()
        .then((value) => value.get(VideosEndpoint.categories(category)));
    return (response.data["trainingVideoCategories"] as List)
        .map((json) => VideoCategoryModel.fromJson(
              json,
              categoryType: category,
            ))
        .toList();
  }

  Future<List<VideoModel>> getVideosByCategory({
    required int categoryId,
    required CategoryType category,
  }) async {
    Response response = await _api.dio().then(
          (value) => value.get(
            VideosEndpoint.categoryVideos(
              category: category,
              categoryId: categoryId,
            ),
          ),
        );
    return (response.data["videos"] as List)
        .map((json) => VideoModel.fromJson(json))
        .toList();
  }

  Future<List<CustomSectionModel>> getCustomSections() async {
    Response response = await _api
        .dio()
        .then((value) => value.get(VideosEndpoint.customSectionList));
    return (response.data["hydra:member"] as List)
        .map((json) => CustomSectionModel.fromJson(json))
        .toList();
  }

  Future<List<VideoCategoryModel>> getCustomCategories(int videoCateId) async {
    try {
      Response response = await _api.dio().then(
          (value) => value.get(VideosEndpoint.customCategory(videoCateId)));
      return (response.data["trainingVideoCategories"] as List)
          .map((json) => VideoCategoryModel.fromJson(
                json,
                categoryType: CategoryType.other,
              ))
          .toList();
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
              VideosEndpoint.customListVideos(
                categoryId,
              ),
            ),
          );
      return (response.data["videos"] as List)
          .map((json) => VideoModel.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception();
    }
  }
}
