import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/testing/service/physic_service/physic_end_point.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/physic_model.dart';

import '../../../../../core/api/dio_client.dart';

class PhysicService{
  final DioClient _api = DioClient();
  Future<PhysicModel?> getAllStepList() async {
    try {
      Response response = await _api.dio().then((value) => value.get("${PhysicEndPoint.homeUrl}/menu"));

      if (response.statusCode == 200 && response.data != null) {
        PhysicModel tests =  PhysicModel.fromJson(response.data);
        return tests;
      }
      return null;
    } catch (e) {
      print('erreur : $e');
      throw Exception(e);
    }
  }
}