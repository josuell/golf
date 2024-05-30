import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/training/service/morphotype/morphotype_endpoint.dart';
import 'package:inside_golf_mobile/app/features/training/service/program/program_endpoint.dart';
import 'package:inside_golf_mobile/app/models/training/morphotype/morphotype_category_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

class MorphotypeService {
  final DioClient _api = DioClient();

  Future<List<MorphotypeCategoryModel>> getAllMorphotypeCategories() async {
    Response response = await _api.dio().then(
          (value) => value.get(MorphotypeEndPoint.morphotypes),
        );
    return (response.data["hydra:member"] as List<dynamic>)
        .map((e) => MorphotypeCategoryModel.fromJson(e))
        .toList();
  }

  Future<List<SubProgramModel>> getSubProgram({required int programId}) async {
    Response response = await _api.dio().then((value) =>
        value.get(ProgramEndPoint.subPrograms(programId: programId)));
    return (response.data["hydra:member"] as List<dynamic>)
        .map((e) => SubProgramModel.fromJson(e))
        .toList();
  }

  Future<SubProgramDetails> getSubProgramDetails(
      {required int subProgramId}) async {
    Response response = await _api.dio().then((value) => value
        .get(ProgramEndPoint.subProgramDetails(subProgramId: subProgramId)));
    return SubProgramDetails.fromJson(response.data);
  }

  Future<List<ProgramPlanModel>> getCompletePlan(
      {required int programId}) async {
    Response response = await _api.dio().then((value) =>
        value.get(ProgramEndPoint.completePlan(subProgramId: programId)));
    var list = response.data["hydra:member"] as List<dynamic>;
    return list.map((e) => ProgramPlanModel.fromJson(e)).toList();
  }
}
