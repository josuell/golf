import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/user/service/utils/utils_end_point.dart';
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
}
