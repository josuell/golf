import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/utils/service/utils_end_point.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';

class UtilsService {
  final DioClient _client = DioClient();
  Future<String> shareLink() async {
    try {
      Dio dio = await _client.dio();
      final method = await dio
          .get(UtilsEndPoint.shareLink)
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return method.data["url"] ?? "";
    } on DioException catch (error) {
      throw Exception(error);
    }
  }

  Future<dynamic> getParameters() async {
    try {
      Dio dio = await _client.dio();
      final method = await dio
          .get(UtilsEndPoint.onBoarding)
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return method.data;
    } on DioException catch (error) {
      throw Exception(error);
    }
  }
}
