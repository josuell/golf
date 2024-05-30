import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/training/service/program/program_endpoint.dart';
import 'package:inside_golf_mobile/app/models/training/program_model.dart';
import 'package:inside_golf_mobile/app/models/training/speed_training_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

class ProgramService {
  final DioClient _api = DioClient();

  Future<List<ProgramModel>> getAllPrograms() async {
    Response response = await _api.dio().then(
          (value) => value.get(ProgramEndpoint.programs),
        );
    return (response.data["hydra:member"] as List<dynamic>)
        .map((e) => ProgramModel.fromJson(e))
        .toList();
  }

  Future<List<SubProgramModel>> getSubProgram({required int programId}) async {
    Response response = await _api.dio().then((value) =>
        value.get(ProgramEndpoint.subPrograms(programId: programId)));
    return (response.data["hydra:member"] as List<dynamic>)
        .map((e) => SubProgramModel.fromJson(e))
        .toList();
  }

  Future<SubProgramDetails> getSubProgramDetails(
      {required int subProgramId}) async {
    Response response = await _api.dio().then((value) => value
        .get(ProgramEndpoint.subProgramDetails(subProgramId: subProgramId)));
    return SubProgramDetails.fromJson(response.data);
  }

  Future<List<ProgramPlanModel>> getCompletePlan(
      {required int programId}) async {
    Response response = await _api.dio().then((value) =>
        value.get(ProgramEndpoint.completePlan(subProgramId: programId)));
    var list = response.data["hydra:member"] as List<dynamic>;
    return list.map((e) => ProgramPlanModel.fromJson(e)).toList();
  }

  Future<List<SpeedTraining>> getSpeedTrainings() async {
    Response response = await _api
        .dio()
        .then((value) => value.get(TrainingEndpoint.speedTrainings));
    var list = response.data["hydra:member"] as List<dynamic>;
    return list.map((e) => SpeedTraining.fromJson(e)).toList();
  }

  Future<List<SpeedTrainingSubThemeModel>> getSubThemes(
      {required int speedTrainingId}) async {
    Response response = await _api.dio().then((value) =>
        value.get(TrainingEndpoint.subTheme(speedTraining: speedTrainingId)));
    var list = response.data["hydra:member"] as List<dynamic>;
    return list.map((e) => SpeedTrainingSubThemeModel.fromJson(e)).toList();
  }

  Future<List<IssueModel>> getIssues({required int subThemeId}) async {
    Response response = await _api.dio().then(
        (value) => value.get(TrainingEndpoint.issues(subTheme: subThemeId)));
    var list = response.data["hydra:member"] as List<dynamic>;
    return list.map((e) => IssueModel.fromJson(e)).toList();
  }

  Future<IssueDetailsModel> getIssueDetails({required int issue}) async {
    Response response = await _api.dio().then(
        (value) => value.get(TrainingEndpoint.issueDetails(issue: issue)));
    return IssueDetailsModel.fromJson(response.data);
  }
}
