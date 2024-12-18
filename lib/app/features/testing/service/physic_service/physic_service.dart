import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/constants/physic_constants.dart';
import 'package:inside_golf_mobile/app/constants/status_code_constants.dart';
import 'package:inside_golf_mobile/app/features/testing/service/physic_service/physic_end_point.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/physic_report.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/physic_model.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/speed/speed_data.dart';

import '../../../../../core/api/dio_client.dart';
import '../../../../models/testing/physic/test_step.dart';

class PhysicService {
  final DioClient _api = DioClient();

  Future<List<TestStep>> getStepListBySkill(String skillName) async {
    final String endPoint = "${PhysicEndPoint.baseUrl}/$skillName";
    try {
      Dio dio = await _api.dio();
      Response response = await dio.get(endPoint);
      if (_isSuccessfulResponse(response)) {
        return _parseSteps(response.data);
      } else {
        return [];
      }
    } catch (e) {
      throw Exception('Error fetching steps: $e');
    }
  }

  Future<SpeedData?> getSpeedData() async {
    final String endPoint = "${PhysicEndPoint.baseUrl}/${PhysicConstants.speed}";
    print("ENDPOINT $endPoint");
    try {
      Dio dio = await _api.dio();
      Response response = await dio.get(endPoint);
      if (_isSuccessfulResponse(response)) {
        return _parseSpeedData(response.data);
      } else {
        return null;
      }
    } catch (e) {
      throw Exception('Error fetching speed data: $e');
    }
  }

  Future<PhysicModel?> getAllStepList() async {
    try {
      Response response =
          await _api.dio().then((value) => value.get("${PhysicEndPoint.homeUrl}/menu"));

      if (response.statusCode == 200 && response.data != null) {
        PhysicModel tests = PhysicModel.fromJson(response.data);
        return tests;
      }
      return null;
    } catch (e) {
      throw Exception(e);
    }
  }

  bool _isSuccessfulResponse(Response response) {
    return _isSuccessfulCode(response) && response.data != null;
  }

  bool _isSuccessfulCode(response) {
    return response.statusCode == StatusCodeConstants.successCode ||
        response.statusCode == StatusCodeConstants.createdCode;
  }

  List<TestStep> _parseSteps(dynamic data) {
    return (data as List).map((item) => TestStep.fromJson(item)).toList();
  }

  SpeedData _parseSpeedData(dynamic data) {
    return SpeedData.fromJson(data);
  }

  Future<PhysicReport?> saveTesting(List<TestStep> testSteps, String skillName) async {
    final String endPoint = "${PhysicEndPoint.baseUrl}/$skillName/report";
    try {
      List<Map<String, dynamic>> testingData = [];
      for (TestStep step in testSteps) {
        testingData.add({
          "uuid": step.uuid,
          "percentage": step.percentage!.toInt(),
        });
      }
      Dio dio = await _api.dio();
      print("alefa $testingData");
      Response response = await dio.post(endPoint, data: testingData);
      print("response $response");
      if (_isSuccessfulResponse(response)) return PhysicReport.fromJson(response.data);
      return null;
    } catch (e) {
      rethrow;
    }
  }

  Future<PhysicReport?> saveSpeedTesting(
      double speed, double distance, String category) async {
    final String endPoint = "${PhysicEndPoint.baseUrl}/${PhysicConstants.speed}/report";
    try {
      Map<String, dynamic> testingData = {
        "speed": speed.toInt(),
        "distance": distance.toInt(),
        "category": category
      };

      Dio dio = await _api.dio();
      Response response = await dio.post(endPoint, data: testingData);
      print("response $response");
      if (_isSuccessfulResponse(response)) return PhysicReport.fromJson(response.data);
      return null;
    } catch (e) {
      rethrow;
    }
  }
}
