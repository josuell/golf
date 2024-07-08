import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/training/service/speed_training/speed_training_endpoint.dart';
import 'package:inside_golf_mobile/app/models/training/speed_training/issue_details_model.dart';
import 'package:inside_golf_mobile/app/models/training/speed_training/issue_model.dart';
import 'package:inside_golf_mobile/app/models/training/speed_training/speed_training_model.dart';
import 'package:inside_golf_mobile/app/models/training/speed_training/speed_training_sub_theme_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

class SpeedTrainingService {
  final DioClient _api = DioClient();

  Future<List<SpeedTrainingModel>> getAllSpeedTraining() async {
    Response response = await _api
        .dio()
        .then(
          (value) => value.get(SpeedTrainingEndPoint.speedTrainings),
        )
        .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    return (response.data["hydra:member"] as List)
        .map((e) => SpeedTrainingModel.fromJson(e))
        .toList();
  }

  Future<List<SpeedTrainingModel>> getSpeedTrainings() async {
    try {
      Response response = await _api
          .dio()
          .then((value) => value.get(SpeedTrainingEndPoint.speedTrainings))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      var list = response.data["hydra:member"] as List<dynamic>;
      return list.map((e) => SpeedTrainingModel.fromJson(e)).toList();
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<List<SpeedTrainingSubThemeModel>> getSubThemes(
      {required int speedTrainingId}) async {
    Response response = await _api
        .dio()
        .then((value) => value.get(
            SpeedTrainingEndPoint.subTheme(speedTraining: speedTrainingId)))
        .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    var list = response.data["hydra:member"] as List<dynamic>;
    return list.map((e) => SpeedTrainingSubThemeModel.fromJson(e)).toList();
  }

  Future<List<IssueModel>> getIssues({required int subThemeId}) async {
    Response response = await _api
        .dio()
        .then((value) =>
            value.get(SpeedTrainingEndPoint.issues(subTheme: subThemeId)))
        .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    var list = response.data["hydra:member"] as List<dynamic>;
    return list.map((e) => IssueModel.fromJson(e)).toList();
  }

  Future<IssueDetailsModel> getIssueDetails({required int issue}) async {
    Response response = await _api
        .dio()
        .then((value) =>
            value.get(SpeedTrainingEndPoint.issueDetails(issue: issue)))
        .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    return IssueDetailsModel.fromJson(response.data);
  }
}
