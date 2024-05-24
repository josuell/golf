import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/training/service/training_endpoint.dart';
import 'package:inside_golf_mobile/app/models/training/program_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

class TrainingService {
  final DioClient _api = DioClient();

  Future<List<ProgramModel>> getAllPrograms() async {
    Response response =
        await _api.dio().then((value) => value.get(TrainingEndpoint.programs));
    return (response.data["hydra:member"] as List<dynamic>)
        .map((e) => ProgramModel.fromJson(e))
        .toList();
  }

  Future<List<SubProgramModel>> getSubProgram({required int programId}) async {
    Response response = await _api.dio().then((value) =>
        value.get(TrainingEndpoint.subPrograms(programId: programId)));
    return (response.data["hydra:member"] as List<dynamic>)
        .map((e) => SubProgramModel.fromJson(e))
        .toList();
  }

  Future<SubProgramDetails> getSubProgramDetails(
      {required int subProgramId}) async {
    Response response = await _api.dio().then((value) => value
        .get(TrainingEndpoint.subProgramDetails(subProgramId: subProgramId)));
    return SubProgramDetails.fromJson(response.data);
  }

  Future<List<ProgramPlanModel>> getCompletePlan(
      {required int programId}) async {
    Response response = await _api.dio().then((value) =>
        value.get(TrainingEndpoint.completePlan(subProgramId: programId)));
    var list = response.data["hydra:member"] as List<dynamic>;
    return list.map((e) => ProgramPlanModel.fromJson(e)).toList();
  }
}
