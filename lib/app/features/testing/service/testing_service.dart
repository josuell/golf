import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/testing/service/testing_end_point.dart';
import 'package:inside_golf_mobile/app/models/testing/testing_model.dart';

import '../../../../core/api/dio_client.dart';
import '../../../constants/constant_value.dart';
import '../../../models/testing/test_model.dart';

class TestingService{
  DioClient api = DioClient();
  Future<TestModel> getParamaterTest(
    String nameTest,
  {
    Map<String,dynamic>? queryParameters
  }
  ) async {
    try {
      Response response =
      await api.dio().then((value) => value.get('${TestingEndPoint.baseUrlTest}$nameTest')).timeout(const Duration(seconds: ConstantValue.timeoutDuration));
  late TestModel testing;
      if(response.statusCode==200){
        testing = TestModel.fromJson(response.data['data']);
        // for(var testStep in response.data['data']){
        //   testing.add(TestingModel.fromJson(testStep));
        // }
      }
      return testing;
    } catch (e) {
      throw Exception();
    }
  }
}