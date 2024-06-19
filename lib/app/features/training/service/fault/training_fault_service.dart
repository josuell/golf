import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/training/service/fault/training_fault_endpoint.dart';
import 'package:inside_golf_mobile/app/models/training/training_faults/training_fault_details.dart';
import 'package:inside_golf_mobile/app/models/training/training_faults/training_faults_parameter_model.dart';
import 'package:inside_golf_mobile/app/models/training/training_faults/section_training_faults_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

class FaultService {
  final DioClient _api = DioClient();

  Future<TrainingFaultParameterModel> getTrainingFaults() async {
    Response response = await _api.dio().then(
          (value) => value.get(FaultEndpoint.list),
        );
    TrainingFaultParameterModel? generalParameterModel;
    List<SectionTrainingFaultModel> sections = [];
    for (var element in (response.data["hydra:member"] as List<dynamic>)) {
      if (element["@type"] == "SectionFault") {
        sections.add(
          SectionTrainingFaultModel.fromJson(element),
        );
      } else if (element["@type"] == "GeneralParameters") {
        generalParameterModel = TrainingFaultParameterModel.fromJson(element);
      }
    }

    if (generalParameterModel != null) {
      generalParameterModel.sections = sections;
    }
    return generalParameterModel!;
  }

  Future<TrainingFaultDetailsModel> getTrainingFaultDetails(
      {required int faultId}) async {
    Response response = await _api
        .dio()
        .then((value) => value.get(FaultEndpoint.details(faultId: faultId)));
    return TrainingFaultDetailsModel.fromJson(response.data);
  }
}
