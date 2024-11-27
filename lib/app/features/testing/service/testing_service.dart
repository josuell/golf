import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/testing/service/testing_end_point.dart';
import 'package:inside_golf_mobile/app/models/testing/boost_model.dart';
import 'package:inside_golf_mobile/app/models/testing/practice/practice_home_model.dart';
import 'package:inside_golf_mobile/app/models/testing/recommendation-model.dart';

import '../../../../core/api/dio_client.dart';
import '../../../constants/status_code_constants.dart';
import '../../../models/testing/option_model.dart';
import '../../../models/testing/test_model.dart';

class TestingService {
  final DioClient _api = DioClient();

  Future<List<PracticeHomeModel>> getPracticeHomeList() async {
    try {
      Response response = await _api.dio().then((value) => value.get(TestingEndPoint.listPracticeHomeTesting));

      if (response.statusCode == 200 && response.data != null) {
        List<PracticeHomeModel> practiceHomeList = (response.data as List).map((item) => PracticeHomeModel.fromJson(item)).toList();
        return practiceHomeList;
      } else {
        return [];
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<BoostModel?> saveTesting(OptionModel optionModel) async {
    try {
      Map<String, dynamic> testingData = {
        "uuid": optionModel.uuid,
        "resultArray": optionModel.selectedScores,
        "resultHCP": optionModel.hcp,
        "situation": optionModel.situationKey,
      };

      print("le ho alefa $testingData");
      Response response = await _api.dio().then(
            (method) => method.post(TestingEndPoint.saveTestingUrl, data: testingData),
          );
      print("status code ${response.statusCode}");
      if (response.statusCode == StatusCodeConstants.createdCode) {
        // print('recommendation: ${response.data['recommendation']}');
        // for (var recommendation in response.data['recommendation']) {
           return (BoostModel.fromJson(response.data));
        // }
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<RecommendationModel>> getRecommendation(String uuid) async {
    try {
      var queryParams = <String, String>{};
      queryParams['uuid'] = uuid;
      Response response = await _api.dio().then((value) => value.get(TestingEndPoint.recommendationUrl, queryParameters: queryParams));
      List<RecommendationModel> recommendations = [];
      if (response.statusCode == StatusCodeConstants.successCode) {
        for (var recommendation in response.data) {
          recommendations.add(RecommendationModel.fromJson(recommendation));
        }
      }
      return recommendations;
    } catch (e) {
      rethrow;
    }
  }

  Future<TestModel> getParameterTest(
    String nameTest,
  ) async {
    try {
      Response response = await _api.dio().then((value) => value.get('${TestingEndPoint.baseUrlTest}$nameTest'));
      late TestModel testing;
      if (response.statusCode == StatusCodeConstants.successCode) {
        testing = TestModel.fromJson(response.data);
      }
      return testing;
    } catch (e) {
      throw Exception();
    }
  }

  Future<OptionModel> getTestDetail(String uuid) async {
    try {
      var queryParams = <String, String>{};
      queryParams['uuid'] = uuid;
      Response response = await _api.dio().then((value) => value.get(TestingEndPoint.detailUrlTest, queryParameters: queryParams));
      OptionModel testing = OptionModel.fromJson(response.data);
      return testing;
    } catch (e) {
      rethrow;
    }
  }
}
