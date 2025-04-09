import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/training/service/program/program_endpoint.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_plan_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_step_plan_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/sub_program_details_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/sub_program_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

class ProgramService {
  final DioClient _api = DioClient();

  Future<List<ProgramModel>> getAllPrograms() async {
    try {
      Response response = await _api
          .dio()
          .then(
            (value) => value.get(ProgramEndPoint.programs),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return (response.data["hydra:member"] as List<dynamic>).map((e) => ProgramModel.fromJson(e)).toList();
    } catch (e) {
      throw Exception();
    }
  }

  Future<List<SubProgramModel>> getSubProgram({required String programUuid}) async {
    Response response = await _api
        .dio()
        .then((value) => value.get(ProgramEndPoint.subPrograms(programUuid: programUuid)))
        .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    if (response.data is List) {
      return (response.data as List<dynamic>).map((e) => SubProgramModel.fromJson(e)).toList();
    } else if (response.data is Map<String, dynamic>) {
      return (response.data["hydra:member"] as List<dynamic>).map((e) => SubProgramModel.fromJson(e)).toList();
    }
    throw Exception();
  }

  Future<SubProgramDetailsModel> getSubProgramDetails({required String subProgramUuid}) async {
    try {
      Response response = await _api
          .dio()
          .then((value) => value.get(ProgramEndPoint.subProgramDetails(subProgramUuid: subProgramUuid)))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return SubProgramDetailsModel.fromJson(response.data);
    } catch (e) {
      throw Exception();
    }
  }

  Future<List<ProgramPlanModel>> getCompletePlan({required String programUuid}) async {
    try {
      Response response = await _api
          .dio()
          .then((value) => value.get(ProgramEndPoint.completePlan(subProgramUuid: programUuid)))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      var list = response.data["hydra:member"] as List<dynamic>;
      return list.map((e) => ProgramPlanModel.fromJson(e)).toList();
    } catch (e) {
      throw Exception();
    }
  }

  Future<List<ProgramStepPlanModel>> getStepProgramList({required String programUuid}) async {
    try {
      Response response = await _api
          .dio()
          .then((value) => value.get(ProgramEndPoint.stepProgram(programUuid: programUuid)))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      print(response);
      return (response.data["stepPlans"] as List<dynamic>).map((e) => ProgramStepPlanModel.fromJson(e)).toList();
    } catch (e) {
      throw Exception();
    }
  }

  Future<dynamic> patchVideoToCompleted({required videoUuId}) async {
    Response response = await _api
        .dio()
        .then((value) => value.patch(ProgramEndPoint.completeVideoStep(videoUuid: videoUuId)))
        .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    return response.data;
  }

  Future<void> getSheet({required int stepPlanId, required String path}) async {
    return _api.dio().then((value) => value.download(ProgramEndPoint.formSheet(stepPlanId: stepPlanId), path));
  }

  Future<dynamic> makeVideoAcquired({required String videoUuId, required bool isAcquired}) async {
    Response res = await _api
        .dio()
        .then(
          (value) => value.post(
              isAcquired ? ProgramEndPoint.acquiredStep(videoUuId: videoUuId) : ProgramEndPoint.uncompletedStep(videoUuId: videoUuId),
              data: {"isCompleted": isAcquired}),
        )
        .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    return res.data;
  }
}
