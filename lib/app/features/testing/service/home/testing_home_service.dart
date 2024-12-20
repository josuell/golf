import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/testing/service/home/testing_home_end_point.dart';
import 'package:inside_golf_mobile/app/models/testing/home/testing_home_model.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/performance_data.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/physic_report.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

import '../../../../models/testing/home/stats_value_model.dart';
import '../../../../models/testing/physic/physic_refact.dart';

class TestingHomeService {
  final DioClient _api = DioClient();

  Future<TestingHomeModel> getTestingHomeData() async {
    try {
      Response response = await _api.dio().then(
            (method) => method.get(TestingHomeEndPoint.testingHome),
          );
      print('testing home data : $response');
      return TestingHomeModel.fromJson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<PhysicReport> getBalanceData(String name) async {
    try {
      String url = '${TestingHomeEndPoint.testingBalance}/$name/result';
      print("URL $url");
      Response response = await _api.dio().then(
            (method) => method.get(url),
          );
      print('response get balance : $response');
      return PhysicReport.fromJson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<List<PhysicRefact>> getPhysicTestingHomeData() async {
    try {
      Response response = await _api.dio().then(
            (method) => method.get('${TestingHomeEndPoint.testingPhysicHome}/report'),
          );
      if ((response.data as List).isNotEmpty) {
        var performance = PerformanceData.fromJson(response.data);
        List<PhysicRefact> result = [];
        for (var entry in performance.categories.entries) {
          result.add(
            PhysicRefact(
              typeTestName: entry.key,
              imageUrl: entry.value.imageUrl,
              average: entry.value.average,
              data: (entry.value.data).map((item) {
                return StatsValueModel(
                  reference: item.testName,
                  situationType: null,
                  value: item.value.toDouble(),
                  index: null,
                );
              }).toList(),
            ),
          );
        }

        return result;
      } else {
        return [];
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}
