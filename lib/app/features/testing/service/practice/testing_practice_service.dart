import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/testing/service/testing_end_point.dart';
import 'package:inside_golf_mobile/app/models/testing/practice/practice_home_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

class TestingPracticeService {
  final DioClient _api = DioClient();

  Future<List<PracticeHomeModel>> getPracticeHomeList() async {
    try {
      Response response = await _api
          .dio()
          .then((value) => value.get(TestingEndPoint.listPracticeHomeTesting));

      if (response.statusCode == 200 && response.data != null) {
        List<PracticeHomeModel> practiceHomeList = (response.data as List)
            .map((item) => PracticeHomeModel.fromJson(item))
            .toList();
        return practiceHomeList;
      } else {
        return [];
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}
