import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/helper/service/helper_end_point.dart';
import 'package:inside_golf_mobile/app/models/helper/home_page_parameter.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';

class UtilsService {
  final DioClient _client = DioClient();
  Future<String> shareLink() async {
    try {
      Dio dio = await _client.dio();
      final method = await dio
          .get(HelperEndPoint.shareLink)
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return method.data["url"] ?? "";
    } on DioException catch (error) {
      throw Exception(error);
    }
  }

  Future<HomePageParameter> getParameters() async {
    try {
      Dio dio = await _client.dio();
      final response = await dio
          .get(HelperEndPoint.onBoarding)
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return HomePageParameter.fromJson(response.data);
    } on DioException catch (error) {
      throw Exception(error);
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
    final dio = await _client.dio();
    dio.options.headers["Content-Type"] = "application/merge-patch+json";
    await dio.patch(
      HelperEndPoint.viewedVideo(videoUuid),
      data: {
        "isViewed": true,
      },
    );
  }
}
