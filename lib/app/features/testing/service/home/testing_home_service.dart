import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/testing/service/home/testing_home_end_point.dart';
import 'package:inside_golf_mobile/app/models/testing/home/testing_home_model.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/report_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

class TestingHomeService {
  final DioClient _api = DioClient();

  Future<TestingHomeModel> getTestingHomeData() async {
    try {
      Response response = await _api.dio().then(
            (method) => method.get(TestingHomeEndPoint.testingHome),
          );
      return TestingHomeModel.fromJson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<Map<String,ReportModel>> getPhysicTestingHomeData() async {
    try {
      Response response = await _api.dio().then(
            (method) => method.get('${TestingHomeEndPoint.testingHome}/report'),
          );
      return response.data ;
    } catch (e) {
      throw Exception(e);
    }
  }
}
