import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/helper/service/helper_end_point.dart';
import 'package:inside_golf_mobile/app/models/helper/home_page_parameter.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';

import '../../../../utils/shared_preference_utils.dart';
import '../../../constants/shared_preference_key.dart';

class UtilsService {
  final DioClient _client = DioClient();
  final prefs = SharedPreferencesUtils.instance;

  Future<String> shareLink() async {
    try {
      Dio dio = await _client.dio();
      final method = await dio.get(HelperEndPoint.shareLink).timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return method.data["url"] ?? "";
    } on DioException catch (error) {
      throw Exception(error);
    }
  }

  Future<HomePageParameter> getParametersFromCache() async {
    try {
      var parameters = await prefs.getStringValue(SharedPreferenceKey.parameters);
      dynamic jsonDecode = json.decode(parameters);
      return HomePageParameter.fromJson(jsonDecode);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> setParametersFromCache(HomePageParameter parameters) async {
    String jsonEncode = json.encode(parameters.toJson());
    await prefs.setStringValue(SharedPreferenceKey.parameters, jsonEncode);
  }

  Future<HomePageParameter> getParameters() async {
    try {
      Dio dio = await _client.dio();
      final response = await dio.get(HelperEndPoint.onBoarding);
      return HomePageParameter.fromJson(response.data);
    } on DioException catch (error) {
      throw Exception(error);
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<HomePageParameter> getParametersOnBoarding() async {
    try {
      HomePageParameter parameters;
      if ((await prefs.getStringValue(SharedPreferenceKey.accessToken)).compareTo('') == 0) {
        parameters = await getParameters();
        await setParametersFromCache(parameters);
      } else {
        parameters = await getParametersFromCache();
      }
      return parameters;
    } catch (e) {
      rethrow;
    }
  }

  Future<String> downloadMedia(
    String url,
    String fileName,
    String savePath,
  ) async {
    try {
      await Dio().download(url, savePath);
      return savePath;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<void> viewVideo({required String videoUuid}) async {
    final dio = await _client.dio(contentType: "application/merge-patch+json");
    await dio.patch(
      HelperEndPoint.viewedVideo(videoUuid),
      data: {
        "isViewed": true,
      },
    );
  }
}
