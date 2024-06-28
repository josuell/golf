import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/training/service/program/program_endpoint.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_plan_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/sub_program_details_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/sub_program_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

class ProgramService {
  final DioClient _api = DioClient();
  Dio api = Dio();

  Future<List<ProgramModel>> getAllPrograms() async {
    try {
      Response response = await _api
          .dio()
          .then(
            (value) => value.get(ProgramEndPoint.programs),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return (response.data["hydra:member"] as List<dynamic>)
          .map((e) => ProgramModel.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception();
    }
  }

  Future<List<SubProgramModel>> getSubProgram({required int programId}) async {
    Response response = await _api
        .dio()
        .then((value) =>
            value.get(ProgramEndPoint.subPrograms(programId: programId)))
        .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    if (response.data is List) {
      return (response.data as List<dynamic>)
          .map((e) => SubProgramModel.fromJson(e))
          .toList();
    } else if (response.data is Map<String, dynamic>) {
      return (response.data["hydra:member"] as List<dynamic>)
          .map((e) => SubProgramModel.fromJson(e))
          .toList();
    }
    throw Exception();
  }

  Future<SubProgramDetails> getSubProgramDetails(
      {required int subProgramId}) async {
    try {
      Response response = await _api
          .dio()
          .then((value) => value.get(
              ProgramEndPoint.subProgramDetails(subProgramId: subProgramId)))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return SubProgramDetails.fromJson(response.data);
    } catch (e) {
      throw Exception();
    }
  }

  Future<List<ProgramPlanModel>> getCompletePlan(
      {required int programId}) async {
    try {
      Response response = await _api
          .dio()
          .then((value) =>
              value.get(ProgramEndPoint.completePlan(subProgramId: programId)))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      var list = response.data["hydra:member"] as List<dynamic>;
      return list.map((e) => ProgramPlanModel.fromJson(e)).toList();
    } catch (e) {
      throw Exception();
    }
  }

  Future<dynamic> getStepProgramList({required programId}) async {
    Response response = await _api
        .dio()
        .then((value) =>
            value.get(ProgramEndPoint.stepProgram(programId: programId)))
        .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    return response.data;
  }

  Future<dynamic> patchVideoToCompleted({required videoUuId}) async {
    Response response = await _api
        .dio()
        .then((value) => value
            .patch(ProgramEndPoint.completeVideoStep(videoUuid: videoUuId)))
        .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    return response.data;
  }

  Future<void> getSheet({required int stepPlanId, required String path}) async {
    return _api.dio().then((value) => value.download(
        ProgramEndPoint.formSheet(stepPlanId: stepPlanId), path));
  }

  Future<dynamic> makeVideoAcquired(
      {required String videoUuId, required Map<String, dynamic> params}) async {
    Response res = await api.patch(
      ProgramEndPoint.acquiredStep(videoUuId: videoUuId),
      data: params,
      options: Options(contentType: 'application/merge-patch+json'),
    );
    // Response res = await _api.dio().then((value) => value.patch(
    //       ProgramEndPoint.acquiredStep(videoUuId: videoUuId),
    //       data: params,
    // options: Options(
    //   contentType : 'application/merge-patch+json'
    // ),
    //     ));
    return res.data;
  }
}
