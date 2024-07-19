import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/training/service/training_fault/training_fault_endpoint.dart';
import 'package:inside_golf_mobile/app/models/training/training_faults/training_fault_details.dart';
import 'package:inside_golf_mobile/app/models/training/training_faults/training_fault_params_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

class FaultService {
  final DioClient _api = DioClient();

  Future<TrainingFaultParamsModel> getTrainingFaults() async {
    try {
      Response response = await _api
          .dio()
          .then(
            (value) => value.get(FaultEndpoint.list),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));

      return TrainingFaultParamsModel.fromJson(response.data);
    } catch (e) {
      throw Exception();
    }
  }

  Future<TrainingFaultDetailsModel> getTrainingFaultDetails(
      {required String faultUuid}) async {
    Response response = await _api
        .dio()
        .then((value) => value.get(FaultEndpoint.details(faultUuid: faultUuid)))
        .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    return TrainingFaultDetailsModel.fromJson(response.data);
  }
}
