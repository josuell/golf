import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/constants/status_code_constants.dart';
import 'package:inside_golf_mobile/app/features/testing/service/physic_service/physic_end_point.dart';

import '../../../../../core/api/dio_client.dart';
import '../../../../models/testing/physic/test_step.dart';

class PhysicService {
  final DioClient _api = DioClient();

  Future<List<TestStep>> getStepListBySkill(String skillName) async {
    final String endPoint = "${PhysicEndPoint.baseUrl}$skillName";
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

  bool _isSuccessfulResponse(Response response) {
    return response.statusCode == StatusCodeConstants.successCode &&
        response.data != null;
  }

  List<TestStep> _parseSteps(dynamic data) {
    return (data as List).map((item) => TestStep.fromJson(item)).toList();
  }
}
