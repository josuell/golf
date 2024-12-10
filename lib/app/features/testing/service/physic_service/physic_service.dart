import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/testing/service/physic_service/physic_end_point.dart';

import '../../../../../core/api/dio_client.dart';
import '../../../../models/testing/physic/test_step.dart';

class PhysicService {
  final DioClient _api = DioClient();

  Future<List<TestStep>> getStepListBySkill(String skillName) async {
    String endPoint = "${PhysicEndPoint.baseUrl}$skillName";
    try {
      Response response = await _api.dio().then((value) => value.get(endPoint));
     // print("List Step $skillName : ${response.data}");
      if (response.statusCode == 200 && response.data != null) {
        List<TestStep> steps = (response.data as List).map((item) => TestStep.fromJson(item)).toList();
        print("List Step $skillName  ${steps[0].metaData?[0].value}");
        return steps;
      } else {
        return [];
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}
