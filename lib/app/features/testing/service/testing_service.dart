import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/testing/service/testing_end_point.dart';

import '../../../../core/api/dio_client.dart';
import '../../../models/testing/test_model.dart';

class TestingService {
  DioClient api = DioClient();

  Future<TestModel> getParamaterTest(
    String nameTest,
  ) async {
    try {
      Response response = await api.dio().then(
          (value) => value.get('${TestingEndPoint.baseUrlTest}$nameTest'));
      late TestModel testing;
      if (response.statusCode == 200) {
        testing = TestModel.fromJson(response.data);
      }
      return testing;
    } catch (e) {
      throw Exception();
    }
  }

  Future<TestModel> getTestDetail(
    String nameTest,
  ) async {
    try {
      Response response = await api.dio().then(
          (value) => value.get('${TestingEndPoint.baseUrlTest}$nameTest'));
      late TestModel testing;
      if (response.statusCode == 200) {
        testing = TestModel.fromJson(response.data);
      }
      return testing;
    } catch (e) {
      throw Exception();
    }
  }
}
