import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/training/service/foul/foul_endpoint.dart';
import 'package:inside_golf_mobile/app/models/training/faults/faults_general_parameter_model.dart';
import 'package:inside_golf_mobile/app/models/training/faults/section_faults_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

class FoulService {
  final DioClient _api = DioClient();

  Future<FaultGeneralParameterModel> getTrainingFaults() async {
    Response response = await _api.dio().then(
          (value) => value.get(FoulEndpoint.list),
        );
    FaultGeneralParameterModel? generalParameterModel;
    List<SectionFaultModel> sections = [];
    for (var element in (response.data["hydra:member"] as List<dynamic>)) {
      if (element["@type"] == "SectionFault") {
        sections.add(
          SectionFaultModel.fromJson(element),
        );
      } else if (element["@type"] == "GeneralParameters") {
        generalParameterModel = FaultGeneralParameterModel.fromJson(element);
      }
    }

    if (generalParameterModel != null) {
      generalParameterModel.sections = sections;
    }
    return generalParameterModel!;
  }
}
