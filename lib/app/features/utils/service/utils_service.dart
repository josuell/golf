import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/utils/service/utils_end_point.dart';
import 'package:inside_golf_mobile/app/models/utils/home_page_parameter.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

class UtilsService {
  final DioClient _client = DioClient();
  Future<String> shareLink() async {
    try {
      Dio dio = await _client.dio();
      final method = await dio.get(UtilsEndPoint.shareLink);
      return method.data["url"] ?? "";
    } on DioException catch (error, stackTrace) {
      throw Exception(error);
    }
  }

  Future<HomePageParameter> getParameters() async {
    try {
      Dio dio = await _client.dio();
      final response = await dio.get(UtilsEndPoint.onBoarding);
      return HomePageParameter.fromJson(response.data);
    } on DioException catch (error) {
      throw Exception(error);
    }
  }
}
